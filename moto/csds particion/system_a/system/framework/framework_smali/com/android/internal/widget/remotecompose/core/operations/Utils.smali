.class public Lcom/android/internal/widget/remotecompose/core/operations/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist asNan(I)F
    .registers 2
    .param p0, "v"    # I

    .line 23
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    or-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public static blacklist clamp(I)I
    .registers 3
    .param p0, "c"    # I

    .line 183
    const/16 v0, 0xff

    .line 184
    .local v0, "n":I
    shr-int/lit8 v1, p0, 0x1f

    not-int v1, v1

    and-int/2addr p0, v1

    .line 185
    sub-int/2addr p0, v0

    .line 186
    shr-int/lit8 v1, p0, 0x1f

    and-int/2addr p0, v1

    .line 187
    add-int/2addr p0, v0

    .line 188
    return p0
.end method

.method public static blacklist colorInt(I)Ljava/lang/String;
    .registers 4
    .param p0, "color"    # I

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "000000000000"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 121
    .local v0, "str":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x8

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist floatToString(F)Ljava/lang/String;
    .registers 3
    .param p0, "value"    # F

    .line 69
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 72
    :cond_24
    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist floatToString(FF)Ljava/lang/String;
    .registers 4
    .param p0, "idvalue"    # F
    .param p1, "value"    # F

    .line 57
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 60
    :cond_2c
    invoke-static {p1}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->floatToString(F)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getActualValue(F)F
    .registers 2
    .param p0, "lr"    # F

    .line 32
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist hsvToRgb(FFF)I
    .registers 12
    .param p0, "hue"    # F
    .param p1, "saturation"    # F
    .param p2, "value"    # F

    .line 200
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float v1, p0, v0

    float-to-int v1, v1

    .line 201
    .local v1, "h":I
    mul-float/2addr v0, p0

    int-to-float v2, v1

    sub-float/2addr v0, v2

    .line 202
    .local v0, "f":F
    const/high16 v2, 0x437f0000    # 255.0f

    mul-float v3, p2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v5, v4, p1

    mul-float/2addr v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v3, v5

    float-to-int v3, v3

    .line 203
    .local v3, "p":I
    mul-float v6, p2, v2

    mul-float v7, v0, p1

    sub-float v7, v4, v7

    mul-float/2addr v6, v7

    add-float/2addr v6, v5

    float-to-int v6, v6

    .line 204
    .local v6, "q":I
    mul-float v7, p2, v2

    sub-float v8, v4, v0

    mul-float/2addr v8, p1

    sub-float/2addr v4, v8

    mul-float/2addr v7, v4

    add-float/2addr v7, v5

    float-to-int v4, v7

    .line 205
    .local v4, "t":I
    mul-float/2addr v2, p2

    add-float/2addr v2, v5

    float-to-int v2, v2

    .line 206
    .local v2, "v":I
    const/high16 v5, -0x1000000

    packed-switch v1, :pswitch_data_62

    .line 221
    const/4 v5, 0x0

    return v5

    .line 218
    :pswitch_31
    shl-int/lit8 v7, v2, 0x10

    shl-int/lit8 v8, v3, 0x8

    add-int/2addr v7, v8

    add-int/2addr v7, v6

    or-int/2addr v5, v7

    return v5

    .line 216
    :pswitch_39
    shl-int/lit8 v7, v4, 0x10

    shl-int/lit8 v8, v3, 0x8

    add-int/2addr v7, v8

    add-int/2addr v7, v2

    or-int/2addr v5, v7

    return v5

    .line 214
    :pswitch_41
    shl-int/lit8 v7, v3, 0x10

    shl-int/lit8 v8, v6, 0x8

    add-int/2addr v7, v8

    add-int/2addr v7, v2

    or-int/2addr v5, v7

    return v5

    .line 212
    :pswitch_49
    shl-int/lit8 v7, v3, 0x10

    shl-int/lit8 v8, v2, 0x8

    add-int/2addr v7, v8

    add-int/2addr v7, v4

    or-int/2addr v5, v7

    return v5

    .line 210
    :pswitch_51
    shl-int/lit8 v7, v6, 0x10

    shl-int/lit8 v8, v2, 0x8

    add-int/2addr v7, v8

    add-int/2addr v7, v3

    or-int/2addr v5, v7

    return v5

    .line 208
    :pswitch_59
    shl-int/lit8 v7, v2, 0x10

    shl-int/lit8 v8, v4, 0x8

    add-int/2addr v7, v8

    add-int/2addr v7, v3

    or-int/2addr v5, v7

    return v5

    nop

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_59
        :pswitch_51
        :pswitch_49
        :pswitch_41
        :pswitch_39
        :pswitch_31
    .end packed-switch
.end method

.method public static blacklist idFromNan(F)I
    .registers 3
    .param p0, "value"    # F

    .line 27
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    .line 28
    .local v0, "b":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    return v1
.end method

.method public static blacklist interpolateColor(IIF)I
    .registers 27
    .param p0, "c1"    # I
    .param p1, "c2"    # I
    .param p2, "t"    # F

    .line 134
    move/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_e6

    const/4 v2, 0x0

    cmpl-float v2, p2, v2

    if-nez v2, :cond_11

    goto/16 :goto_e6

    .line 136
    :cond_11
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, p2, v2

    if-nez v2, :cond_18

    .line 137
    return v1

    .line 139
    :cond_18
    shr-int/lit8 v2, v0, 0x18

    and-int/lit16 v2, v2, 0xff

    .line 140
    .local v2, "a":I
    shr-int/lit8 v3, v0, 0x10

    and-int/lit16 v3, v3, 0xff

    .line 141
    .local v3, "r":I
    shr-int/lit8 v4, v0, 0x8

    and-int/lit16 v4, v4, 0xff

    .line 142
    .local v4, "g":I
    and-int/lit16 v5, v0, 0xff

    .line 143
    .local v5, "b":I
    int-to-float v6, v3

    const/high16 v7, 0x437f0000    # 255.0f

    div-float/2addr v6, v7

    float-to-double v8, v6

    const-wide v10, 0x400199999999999aL    # 2.2

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    double-to-float v6, v8

    .line 144
    .local v6, "f_r":F
    int-to-float v8, v4

    div-float/2addr v8, v7

    float-to-double v8, v8

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v8

    double-to-float v8, v8

    .line 145
    .local v8, "f_g":F
    int-to-float v9, v5

    div-float/2addr v9, v7

    float-to-double v12, v9

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    double-to-float v9, v12

    .line 146
    .local v9, "f_b":F
    move v12, v6

    .line 147
    .local v12, "c1fr":F
    move v13, v8

    .line 148
    .local v13, "c1fg":F
    move v14, v9

    .line 149
    .local v14, "c1fb":F
    int-to-float v15, v2

    div-float/2addr v15, v7

    .line 151
    .local v15, "c1fa":F
    shr-int/lit8 v10, v1, 0x18

    and-int/lit16 v2, v10, 0xff

    .line 152
    shr-int/lit8 v10, v1, 0x10

    and-int/lit16 v3, v10, 0xff

    .line 153
    shr-int/lit8 v10, v1, 0x8

    and-int/lit16 v4, v10, 0xff

    .line 154
    and-int/lit16 v5, v1, 0xff

    .line 155
    int-to-float v10, v3

    div-float/2addr v10, v7

    float-to-double v10, v10

    move/from16 v19, v8

    const-wide v7, 0x400199999999999aL    # 2.2

    .end local v8    # "f_g":F
    .local v19, "f_g":F
    invoke-static {v10, v11, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    double-to-float v6, v10

    .line 156
    int-to-float v10, v4

    const/high16 v11, 0x437f0000    # 255.0f

    div-float/2addr v10, v11

    move/from16 v16, v12

    .end local v12    # "c1fr":F
    .local v16, "c1fr":F
    float-to-double v11, v10

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    double-to-float v10, v10

    .line 157
    .end local v19    # "f_g":F
    .local v10, "f_g":F
    int-to-float v11, v5

    const/high16 v12, 0x437f0000    # 255.0f

    div-float/2addr v11, v12

    float-to-double v11, v11

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v7, v7

    .line 158
    .end local v9    # "f_b":F
    .local v7, "f_b":F
    move v8, v6

    .line 159
    .local v8, "c2fr":F
    move v9, v10

    .line 160
    .local v9, "c2fg":F
    move v11, v7

    .line 161
    .local v11, "c2fb":F
    int-to-float v12, v2

    const/high16 v17, 0x437f0000    # 255.0f

    div-float v12, v12, v17

    .line 162
    .local v12, "c2fa":F
    sub-float v17, v8, v16

    mul-float v17, v17, p2

    add-float v6, v16, v17

    .line 163
    sub-float v17, v9, v13

    mul-float v17, v17, p2

    add-float v10, v13, v17

    .line 164
    sub-float v17, v11, v14

    mul-float v17, v17, p2

    add-float v7, v14, v17

    .line 165
    sub-float v17, v12, v15

    mul-float v17, v17, p2

    add-float v17, v15, v17

    .line 167
    .local v17, "f_a":F
    move/from16 v19, v2

    .end local v2    # "a":I
    .local v19, "a":I
    float-to-double v1, v6

    move/from16 v20, v3

    move/from16 v21, v4

    .end local v3    # "r":I
    .end local v4    # "g":I
    .local v20, "r":I
    .local v21, "g":I
    const-wide v3, 0x3fdd1745d1745d17L    # 0.45454545454545453

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-static {v1}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->clamp(I)I

    move-result v1

    .line 168
    .local v1, "outr":I
    move/from16 v18, v5

    move/from16 v22, v6

    .end local v5    # "b":I
    .end local v6    # "f_r":F
    .local v18, "b":I
    .local v22, "f_r":F
    float-to-double v5, v10

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v2

    float-to-int v5, v5

    invoke-static {v5}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->clamp(I)I

    move-result v5

    .line 169
    .local v5, "outg":I
    move v6, v8

    move/from16 v23, v9

    .end local v8    # "c2fr":F
    .end local v9    # "c2fg":F
    .local v6, "c2fr":F
    .local v23, "c2fg":F
    float-to-double v8, v7

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->clamp(I)I

    move-result v3

    .line 170
    .local v3, "outb":I
    mul-float v2, v2, v17

    float-to-int v2, v2

    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->clamp(I)I

    move-result v2

    .line 173
    .local v2, "outa":I
    shl-int/lit8 v4, v2, 0x18

    shl-int/lit8 v8, v1, 0x10

    or-int/2addr v4, v8

    shl-int/lit8 v8, v5, 0x8

    or-int/2addr v4, v8

    or-int/2addr v4, v3

    return v4

    .line 135
    .end local v1    # "outr":I
    .end local v2    # "outa":I
    .end local v3    # "outb":I
    .end local v5    # "outg":I
    .end local v6    # "c2fr":F
    .end local v7    # "f_b":F
    .end local v10    # "f_g":F
    .end local v11    # "c2fb":F
    .end local v12    # "c2fa":F
    .end local v13    # "c1fg":F
    .end local v14    # "c1fb":F
    .end local v15    # "c1fa":F
    .end local v16    # "c1fr":F
    .end local v17    # "f_a":F
    .end local v18    # "b":I
    .end local v19    # "a":I
    .end local v20    # "r":I
    .end local v21    # "g":I
    .end local v22    # "f_r":F
    .end local v23    # "c2fg":F
    :cond_e6
    :goto_e6
    return v0
.end method

.method public static blacklist isVariable(F)Z
    .registers 4
    .param p0, "v"    # F

    .line 106
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 107
    invoke-static {p0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v0

    .line 108
    .local v0, "id":I
    const/16 v2, 0x28

    if-gt v0, v2, :cond_13

    const/16 v2, 0xa

    if-ge v0, v2, :cond_14

    :cond_13
    const/4 v1, 0x1

    :cond_14
    return v1

    .line 110
    .end local v0    # "id":I
    :cond_15
    return v1
.end method

.method public static blacklist log(Ljava/lang/String;)V
    .registers 5
    .param p0, "str"    # Ljava/lang/String;

    .line 80
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    .line 81
    .local v0, "s":Ljava/lang/StackTraceElement;
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 82
    return-void
.end method

.method public static blacklist logStack(Ljava/lang/String;I)V
    .registers 9
    .param p0, "str"    # Ljava/lang/String;
    .param p1, "n"    # I

    .line 90
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 91
    .local v0, "st":[Ljava/lang/StackTraceElement;
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_a
    add-int/lit8 v2, p1, 0x1

    if-ge v1, v2, :cond_59

    .line 92
    aget-object v2, v0, v1

    .line 93
    .local v2, "s":Ljava/lang/StackTraceElement;
    new-instance v3, Ljava/lang/String;

    new-array v4, v1, [C

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([C)V

    const/4 v4, 0x0

    const/16 v5, 0x20

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    .line 94
    .local v3, "space":Ljava/lang/String;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 95
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 94
    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 91
    .end local v2    # "s":Ljava/lang/StackTraceElement;
    .end local v3    # "space":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 97
    .end local v1    # "i":I
    :cond_59
    return-void
.end method

.method static blacklist trimString(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5
    .param p0, "str"    # Ljava/lang/String;
    .param p1, "n"    # I

    .line 44
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_20

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, p1, -0x3

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 47
    :cond_20
    return-object p0
.end method
