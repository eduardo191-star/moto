.class public final Lcom/android/server/display/brightness/BrightnessReason;
.super Ljava/lang/Object;
.source "BrightnessReason.java"


# static fields
.field public static final ADJUSTMENT_AUTO:I = 0x2

.field public static final ADJUSTMENT_AUTO_TEMP:I = 0x1

.field public static final MODIFIER_DIMMED:I = 0x1

.field public static final MODIFIER_HDR:I = 0x4

.field public static final MODIFIER_LOW_POWER:I = 0x2

.field public static final MODIFIER_MASK:I = 0x3f

.field public static final MODIFIER_MIN_LUX:I = 0x10

.field public static final MODIFIER_MIN_USER_SET_LOWER_BOUND:I = 0x20

.field public static final MODIFIER_THROTTLED:I = 0x8

.field public static final REASON_AUTOMATIC:I = 0x4

.field public static final REASON_BOOST:I = 0x8

.field public static final REASON_DOZE:I = 0x2

.field public static final REASON_DOZE_DEFAULT:I = 0x3

.field public static final REASON_DOZE_MANUAL:I = 0xc

.field public static final REASON_FOLLOWER:I = 0xa

.field public static final REASON_MANUAL:I = 0x1

.field public static final REASON_MAX:I = 0xc

.field public static final REASON_OFFLOAD:I = 0xb

.field public static final REASON_OVERRIDE:I = 0x6

.field public static final REASON_SCREEN_OFF:I = 0x5

.field public static final REASON_SCREEN_OFF_BRIGHTNESS_SENSOR:I = 0x9

.field public static final REASON_TEMPORARY:I = 0x7

.field public static final REASON_UNKNOWN:I = 0x0

.field private static final TAG:Ljava/lang/String; = "BrightnessReason"


# instance fields
.field private mModifier:I

.field private mReason:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private reasonToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "reason"    # I

    .line 188
    packed-switch p1, :pswitch_data_34

    .line 214
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 212
    :pswitch_8
    const-string v0, "doze_manual"

    return-object v0

    .line 210
    :pswitch_b
    const-string/jumbo v0, "offload"

    return-object v0

    .line 208
    :pswitch_f
    const-string/jumbo v0, "follower"

    return-object v0

    .line 206
    :pswitch_13
    const-string/jumbo v0, "screen_off_brightness_sensor"

    return-object v0

    .line 204
    :pswitch_17
    const-string v0, "boost"

    return-object v0

    .line 202
    :pswitch_1a
    const-string/jumbo v0, "temporary"

    return-object v0

    .line 200
    :pswitch_1e
    const-string/jumbo v0, "override"

    return-object v0

    .line 198
    :pswitch_22
    const-string/jumbo v0, "screen_off"

    return-object v0

    .line 196
    :pswitch_26
    const-string v0, "automatic"

    return-object v0

    .line 194
    :pswitch_29
    const-string v0, "doze_default"

    return-object v0

    .line 192
    :pswitch_2c
    const-string v0, "doze"

    return-object v0

    .line 190
    :pswitch_2f
    const-string/jumbo v0, "manual"

    return-object v0

    nop

    :pswitch_data_34
    .packed-switch 0x1
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_22
        :pswitch_1e
        :pswitch_1a
        :pswitch_17
        :pswitch_13
        :pswitch_f
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method


# virtual methods
.method public addModifier(I)V
    .registers 3
    .param p1, "modifier"    # I

    .line 85
    iget v0, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    or-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/android/server/display/brightness/BrightnessReason;->setModifier(I)V

    .line 86
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "obj"    # Ljava/lang/Object;

    .line 91
    instance-of v0, p1, Lcom/android/server/display/brightness/BrightnessReason;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 92
    return v1

    .line 94
    :cond_6
    move-object v0, p1

    check-cast v0, Lcom/android/server/display/brightness/BrightnessReason;

    .line 95
    .local v0, "other":Lcom/android/server/display/brightness/BrightnessReason;
    iget v2, v0, Lcom/android/server/display/brightness/BrightnessReason;->mReason:I

    iget v3, p0, Lcom/android/server/display/brightness/BrightnessReason;->mReason:I

    if-ne v2, v3, :cond_16

    iget v2, v0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    iget v3, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    if-ne v2, v3, :cond_16

    const/4 v1, 0x1

    :cond_16
    return v1
.end method

.method public getModifier()I
    .registers 2

    .line 170
    iget v0, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    return v0
.end method

.method public getReason()I
    .registers 2

    .line 166
    iget v0, p0, Lcom/android/server/display/brightness/BrightnessReason;->mReason:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    .line 100
    iget v0, p0, Lcom/android/server/display/brightness/BrightnessReason;->mReason:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public set(Lcom/android/server/display/brightness/BrightnessReason;)V
    .registers 4
    .param p1, "other"    # Lcom/android/server/display/brightness/BrightnessReason;

    .line 75
    const/4 v0, 0x0

    if-nez p1, :cond_5

    move v1, v0

    goto :goto_7

    :cond_5
    iget v1, p1, Lcom/android/server/display/brightness/BrightnessReason;->mReason:I

    :goto_7
    invoke-virtual {p0, v1}, Lcom/android/server/display/brightness/BrightnessReason;->setReason(I)V

    .line 76
    if-nez p1, :cond_d

    goto :goto_f

    :cond_d
    iget v0, p1, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    :goto_f
    invoke-virtual {p0, v0}, Lcom/android/server/display/brightness/BrightnessReason;->setModifier(I)V

    .line 77
    return-void
.end method

.method public setModifier(I)V
    .registers 4
    .param p1, "modifier"    # I

    .line 179
    and-int/lit8 v0, p1, -0x40

    if-eqz v0, :cond_1f

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "brightness modifier out of bounds: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 180
    const-string v1, "BrightnessReason"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_21

    .line 183
    :cond_1f
    iput p1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    .line 185
    :goto_21
    return-void
.end method

.method public setReason(I)V
    .registers 4
    .param p1, "reason"    # I

    .line 158
    if-ltz p1, :cond_6

    const/16 v0, 0xc

    if-le p1, v0, :cond_7

    :cond_6
    goto :goto_a

    .line 161
    :cond_7
    iput p1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mReason:I

    goto :goto_20

    .line 159
    :goto_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "brightness reason out of bounds: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BrightnessReason"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :goto_20
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 105
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/display/brightness/BrightnessReason;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString(I)Ljava/lang/String;
    .registers 6
    .param p1, "adjustments"    # I

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 117
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mReason:I

    invoke-direct {p0, v1}, Lcom/android/server/display/brightness/BrightnessReason;->reasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    and-int/lit8 v1, p1, 0x1

    if-eqz v1, :cond_1c

    .line 120
    const-string v1, " temp_adj"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    :cond_1c
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_25

    .line 123
    const-string v1, " auto_adj"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    :cond_25
    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_30

    .line 126
    const-string v1, " low_pwr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    :cond_30
    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_3b

    .line 129
    const-string v1, " dim"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    :cond_3b
    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_46

    .line 132
    const-string v1, " hdr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    :cond_46
    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_51

    .line 135
    const-string v1, " throttled"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    :cond_51
    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_5c

    .line 138
    const-string v1, " lux_lower_bound"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    :cond_5c
    iget v1, p0, Lcom/android/server/display/brightness/BrightnessReason;->mModifier:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_67

    .line 141
    const-string v1, " user_min_pref"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    :cond_67
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    .line 144
    .local v1, "strlen":I
    add-int/lit8 v2, v1, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    const/16 v3, 0x5b

    if-ne v2, v3, :cond_7b

    .line 145
    add-int/lit8 v2, v1, -0x2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_80

    .line 147
    :cond_7b
    const-string v2, " ]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    :goto_80
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
