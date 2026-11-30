.class public Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;
.super Ljava/lang/Object;
.source "PaintBundle.java"


# static fields
.field public static final blacklist ALPHA:I = 0xc

.field public static final blacklist ANTI_ALIAS:I = 0xe

.field public static final blacklist BLEND_MODE:I = 0x12

.field public static final blacklist BLEND_MODE_CLEAR:I = 0x0

.field public static final blacklist BLEND_MODE_COLOR:I = 0x1b

.field public static final blacklist BLEND_MODE_COLOR_BURN:I = 0x13

.field public static final blacklist BLEND_MODE_COLOR_DODGE:I = 0x12

.field public static final blacklist BLEND_MODE_DARKEN:I = 0x10

.field public static final blacklist BLEND_MODE_DIFFERENCE:I = 0x16

.field public static final blacklist BLEND_MODE_DST:I = 0x2

.field public static final blacklist BLEND_MODE_DST_ATOP:I = 0xa

.field public static final blacklist BLEND_MODE_DST_IN:I = 0x6

.field public static final blacklist BLEND_MODE_DST_OUT:I = 0x8

.field public static final blacklist BLEND_MODE_DST_OVER:I = 0x4

.field public static final blacklist BLEND_MODE_EXCLUSION:I = 0x17

.field public static final blacklist BLEND_MODE_HARD_LIGHT:I = 0x14

.field public static final blacklist BLEND_MODE_HUE:I = 0x19

.field public static final blacklist BLEND_MODE_LIGHTEN:I = 0x11

.field public static final blacklist BLEND_MODE_LUMINOSITY:I = 0x1c

.field public static final blacklist BLEND_MODE_MODULATE:I = 0xd

.field public static final blacklist BLEND_MODE_MULTIPLY:I = 0x18

.field public static final blacklist BLEND_MODE_NULL:I = 0x1d

.field public static final blacklist BLEND_MODE_OVERLAY:I = 0xf

.field public static final blacklist BLEND_MODE_PLUS:I = 0xc

.field public static final blacklist BLEND_MODE_SATURATION:I = 0x1a

.field public static final blacklist BLEND_MODE_SCREEN:I = 0xe

.field public static final blacklist BLEND_MODE_SOFT_LIGHT:I = 0x15

.field public static final blacklist BLEND_MODE_SRC:I = 0x1

.field public static final blacklist BLEND_MODE_SRC_ATOP:I = 0x9

.field public static final blacklist BLEND_MODE_SRC_IN:I = 0x5

.field public static final blacklist BLEND_MODE_SRC_OUT:I = 0x7

.field public static final blacklist BLEND_MODE_SRC_OVER:I = 0x3

.field public static final blacklist BLEND_MODE_XOR:I = 0xb

.field public static final blacklist COLOR:I = 0x4

.field public static final blacklist COLOR_FILTER:I = 0xd

.field public static final blacklist COLOR_ID:I = 0x13

.field public static final blacklist FILTER_BITMAP:I = 0x11

.field public static final blacklist FONT_BOLD:I = 0x1

.field public static final blacklist FONT_BOLD_ITALIC:I = 0x3

.field public static final blacklist FONT_ITALIC:I = 0x2

.field public static final blacklist FONT_NORMAL:I = 0x0

.field public static final blacklist FONT_TYPE_DEFAULT:I = 0x0

.field public static final blacklist FONT_TYPE_MONOSPACE:I = 0x3

.field public static final blacklist FONT_TYPE_SANS_SERIF:I = 0x1

.field public static final blacklist FONT_TYPE_SERIF:I = 0x2

.field public static final blacklist GRADIENT:I = 0xb

.field public static final blacklist IMAGE_FILTER_QUALITY:I = 0xa

.field public static final blacklist LINEAR_GRADIENT:I = 0x0

.field public static final blacklist PORTER_MODE_ADD:I = 0x1e

.field public static final blacklist RADIAL_GRADIENT:I = 0x1

.field public static final blacklist SHADER:I = 0x9

.field public static final blacklist STROKE_CAP:I = 0x7

.field public static final blacklist STROKE_JOIN:I = 0xf

.field public static final blacklist STROKE_MITER:I = 0x6

.field public static final blacklist STROKE_WIDTH:I = 0x5

.field public static final blacklist STYLE:I = 0x8

.field public static final blacklist STYLE_FILL:I = 0x0

.field public static final blacklist STYLE_FILL_AND_STROKE:I = 0x2

.field public static final blacklist STYLE_STROKE:I = 0x1

.field public static final blacklist SWEEP_GRADIENT:I = 0x2

.field public static final blacklist TEXT_SIZE:I = 0x1

.field public static final blacklist TYPEFACE:I = 0x10


# instance fields
.field blacklist mArray:[I

.field blacklist mOutArray:[I

.field blacklist mPos:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const/16 v0, 0xc8

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    .line 32
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    return-void
.end method

.method private static blacklist asFloatStr(I)Ljava/lang/String;
    .registers 4
    .param p0, "value"    # I

    .line 173
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 174
    .local v0, "fValue":F
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 177
    :cond_28
    invoke-static {v0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist blendModeString(I)Ljava/lang/String;
    .registers 2
    .param p0, "mode"    # I

    .line 814
    const-string v0, "null"

    packed-switch p0, :pswitch_data_62

    .line 878
    return-object v0

    .line 876
    :pswitch_6
    const-string v0, "ADD"

    return-object v0

    .line 874
    :pswitch_9
    return-object v0

    .line 872
    :pswitch_a
    const-string v0, "LUMINOSITY"

    return-object v0

    .line 870
    :pswitch_d
    const-string v0, "COLOR"

    return-object v0

    .line 868
    :pswitch_10
    const-string v0, "SATURATION"

    return-object v0

    .line 866
    :pswitch_13
    const-string v0, "HUE"

    return-object v0

    .line 864
    :pswitch_16
    const-string v0, "MULTIPLY"

    return-object v0

    .line 862
    :pswitch_19
    const-string v0, "EXCLUSION"

    return-object v0

    .line 860
    :pswitch_1c
    const-string v0, "DIFFERENCE"

    return-object v0

    .line 858
    :pswitch_1f
    const-string v0, "SOFT_LIGHT"

    return-object v0

    .line 856
    :pswitch_22
    const-string v0, "HARD_LIGHT"

    return-object v0

    .line 854
    :pswitch_25
    const-string v0, "COLOR_BURN"

    return-object v0

    .line 852
    :pswitch_28
    const-string v0, "COLOR_DODGE"

    return-object v0

    .line 850
    :pswitch_2b
    const-string v0, "LIGHTEN"

    return-object v0

    .line 848
    :pswitch_2e
    const-string v0, "DARKEN"

    return-object v0

    .line 846
    :pswitch_31
    const-string v0, "OVERLAY"

    return-object v0

    .line 844
    :pswitch_34
    const-string v0, "SCREEN"

    return-object v0

    .line 842
    :pswitch_37
    const-string v0, "MODULATE"

    return-object v0

    .line 840
    :pswitch_3a
    const-string v0, "PLUS"

    return-object v0

    .line 838
    :pswitch_3d
    const-string v0, "XOR"

    return-object v0

    .line 836
    :pswitch_40
    const-string v0, "DST_ATOP"

    return-object v0

    .line 834
    :pswitch_43
    const-string v0, "SRC_ATOP"

    return-object v0

    .line 832
    :pswitch_46
    const-string v0, "DST_OUT"

    return-object v0

    .line 830
    :pswitch_49
    const-string v0, "SRC_OUT"

    return-object v0

    .line 828
    :pswitch_4c
    const-string v0, "DST_IN"

    return-object v0

    .line 826
    :pswitch_4f
    const-string v0, "SRC_IN"

    return-object v0

    .line 824
    :pswitch_52
    const-string v0, "DST_OVER"

    return-object v0

    .line 822
    :pswitch_55
    const-string v0, "SRC_OVER"

    return-object v0

    .line 820
    :pswitch_58
    const-string v0, "DST"

    return-object v0

    .line 818
    :pswitch_5b
    const-string v0, "SRC"

    return-object v0

    .line 816
    :pswitch_5e
    const-string v0, "CLEAR"

    return-object v0

    nop

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_5e
        :pswitch_5b
        :pswitch_58
        :pswitch_55
        :pswitch_52
        :pswitch_4f
        :pswitch_4c
        :pswitch_49
        :pswitch_46
        :pswitch_43
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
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
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static blacklist colorInt(I)Ljava/lang/String;
    .registers 4
    .param p0, "color"    # I

    .line 157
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

    .line 158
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

.method private static blacklist colorInt([I)Ljava/lang/String;
    .registers 5
    .param p0, "color"    # [I

    .line 162
    const-string v0, "["

    .line 163
    .local v0, "str":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3
    array-length v2, p0

    if-ge v1, v2, :cond_35

    .line 164
    if-lez v1, :cond_1b

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 167
    :cond_1b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, p0, v1

    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->colorInt(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 163
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 169
    .end local v1    # "i":I
    :cond_35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private blacklist fixColor(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I
    .registers 4
    .param p1, "colorId"    # I
    .param p2, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 987
    invoke-virtual {p2, p1}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getColor(I)I

    move-result v0

    .line 988
    .local v0, "n":I
    return v0
.end method

.method private blacklist fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I
    .registers 6
    .param p1, "val"    # I
    .param p2, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 978
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 979
    .local v0, "v":F
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 980
    invoke-static {v0}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v1

    .line 981
    .local v1, "id":I
    invoke-virtual {p2, v1}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->getFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    return v2

    .line 983
    .end local v1    # "id":I
    :cond_17
    return p1
.end method

.method private blacklist toName(I)Ljava/lang/String;
    .registers 4
    .param p1, "id"    # I

    .line 123
    packed-switch p1, :pswitch_data_46

    .line 153
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "????"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 143
    :pswitch_1b
    const-string v0, "BLEND_MODE"

    return-object v0

    .line 145
    :pswitch_1e
    const-string v0, "FILTER_BITMAP"

    return-object v0

    .line 133
    :pswitch_21
    const-string v0, "TYPEFACE"

    return-object v0

    .line 151
    :pswitch_24
    const-string v0, "COLOR_FILTER"

    return-object v0

    .line 149
    :pswitch_27
    const-string v0, "ALPHA"

    return-object v0

    .line 147
    :pswitch_2a
    const-string v0, "GRADIENT_LINEAR"

    return-object v0

    .line 141
    :pswitch_2d
    const-string v0, "IMAGE_FILTER_QUALITY"

    return-object v0

    .line 139
    :pswitch_30
    const-string v0, "SHADER"

    return-object v0

    .line 137
    :pswitch_33
    const-string v0, "STYLE"

    return-object v0

    .line 135
    :pswitch_36
    const-string v0, "CAP"

    return-object v0

    .line 131
    :pswitch_39
    const-string v0, "STROKE_MITER"

    return-object v0

    .line 129
    :pswitch_3c
    const-string v0, "STROKE_WIDTH"

    return-object v0

    .line 127
    :pswitch_3f
    const-string v0, "COLOR"

    return-object v0

    .line 125
    :pswitch_42
    const-string v0, "TEXT_SIZE"

    return-object v0

    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_42
        :pswitch_3
        :pswitch_3
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_3
        :pswitch_3
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
    .end packed-switch
.end method


# virtual methods
.method public blacklist applyPaintChange(Lcom/android/internal/widget/remotecompose/core/PaintContext;Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;)V
    .registers 11
    .param p1, "paintContext"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;
    .param p2, "p"    # Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;

    .line 40
    const/4 v0, 0x0

    .line 41
    .local v0, "i":I
    const/4 v1, 0x0

    .line 42
    .local v1, "mask":I
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    if-nez v2, :cond_a

    .line 43
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iput-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    .line 45
    :cond_a
    :goto_a
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-ge v0, v2, :cond_d1

    .line 46
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v3, v0, 0x1

    .end local v0    # "i":I
    .local v3, "i":I
    aget v0, v2, v0

    .line 47
    .local v0, "cmd":I
    add-int/lit8 v2, v0, -0x1

    const/4 v4, 0x1

    shl-int v2, v4, v2

    or-int/2addr v1, v2

    .line 48
    const v2, 0xffff

    and-int/2addr v2, v0

    const/4 v5, 0x0

    packed-switch v2, :pswitch_data_da

    :pswitch_22
    goto/16 :goto_ce

    .line 95
    :pswitch_24
    shr-int/lit8 v2, v0, 0x10

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setBlendMode(I)V

    .line 96
    goto/16 :goto_ce

    .line 99
    :pswitch_2b
    shr-int/lit8 v2, v0, 0x10

    if-eqz v2, :cond_30

    goto :goto_31

    :cond_30
    move v4, v5

    :goto_31
    invoke-interface {p2, v4}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setFilterBitmap(Z)V

    .line 100
    goto/16 :goto_ce

    .line 54
    :pswitch_36
    shr-int/lit8 v2, v0, 0x10

    .line 55
    .local v2, "style":I
    and-int/lit16 v6, v2, 0x3ff

    .line 56
    .local v6, "weight":I
    shr-int/lit8 v7, v2, 0xa

    if-lez v7, :cond_3f

    goto :goto_40

    :cond_3f
    move v4, v5

    .line 57
    .local v4, "italic":Z
    :goto_40
    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v7, v3, 0x1

    .end local v3    # "i":I
    .local v7, "i":I
    aget v3, v5, v3

    .line 59
    .local v3, "font_type":I
    invoke-interface {p2, v3, v6, v4}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setTypeFace(IIZ)V

    .line 60
    move v0, v7

    goto/16 :goto_cf

    .line 87
    .end local v2    # "style":I
    .end local v4    # "italic":Z
    .end local v6    # "weight":I
    .end local v7    # "i":I
    .local v3, "i":I
    :pswitch_4c
    shr-int/lit8 v2, v0, 0x10

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setStrokeJoin(I)V

    .line 88
    goto/16 :goto_ce

    .line 107
    :pswitch_53
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .local v4, "i":I
    aget v2, v2, v3

    shr-int/lit8 v3, v0, 0x10

    invoke-interface {p2, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setColorFilter(II)V

    .line 108
    move v0, v4

    goto/16 :goto_cf

    .line 111
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :pswitch_61
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setAlpha(F)V

    move v0, v4

    goto/16 :goto_cf

    .line 103
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :pswitch_71
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    invoke-virtual {p0, v0, v2, v3, p2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->callSetGradient(I[IILcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;)I

    move-result v2

    .line 104
    .end local v3    # "i":I
    .local v2, "i":I
    move v0, v2

    goto :goto_cf

    .line 91
    .end local v2    # "i":I
    .restart local v3    # "i":I
    :pswitch_79
    shr-int/lit8 v2, v0, 0x10

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setImageFilterQuality(I)V

    .line 92
    goto :goto_ce

    .line 83
    :pswitch_7f
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget v2, v2, v3

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setShader(I)V

    .line 84
    move v0, v4

    goto :goto_cf

    .line 79
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :pswitch_8a
    shr-int/lit8 v2, v0, 0x10

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setStyle(I)V

    .line 80
    goto :goto_ce

    .line 75
    :pswitch_90
    shr-int/lit8 v2, v0, 0x10

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setStrokeCap(I)V

    .line 76
    goto :goto_ce

    .line 71
    :pswitch_96
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setStrokeMiter(F)V

    .line 72
    move v0, v4

    goto :goto_cf

    .line 67
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :pswitch_a5
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setStrokeWidth(F)V

    .line 68
    move v0, v4

    goto :goto_cf

    .line 63
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :pswitch_b4
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget v2, v2, v3

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setColor(I)V

    .line 64
    move v0, v4

    goto :goto_cf

    .line 50
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :pswitch_bf
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "i":I
    .restart local v4    # "i":I
    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-interface {p2, v2}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setTextSize(F)V

    .line 51
    move v0, v4

    goto :goto_cf

    .line 115
    .end local v0    # "cmd":I
    .end local v4    # "i":I
    .restart local v3    # "i":I
    :goto_ce
    move v0, v3

    .end local v3    # "i":I
    .local v0, "i":I
    :goto_cf
    goto/16 :goto_a

    .line 117
    :cond_d1
    not-int v2, v1

    and-int/lit16 v1, v2, 0x1fff

    .line 119
    int-to-long v2, v1

    invoke-interface {p2, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->clear(J)V

    .line 120
    return-void

    nop

    :pswitch_data_da
    .packed-switch 0x1
        :pswitch_bf
        :pswitch_22
        :pswitch_22
        :pswitch_b4
        :pswitch_a5
        :pswitch_96
        :pswitch_90
        :pswitch_8a
        :pswitch_7f
        :pswitch_79
        :pswitch_71
        :pswitch_61
        :pswitch_53
        :pswitch_22
        :pswitch_4c
        :pswitch_36
        :pswitch_2b
        :pswitch_24
        :pswitch_b4
    .end packed-switch
.end method

.method blacklist callPrintGradient(I[IILjava/lang/StringBuilder;)I
    .registers 22
    .param p1, "cmd"    # I
    .param p2, "array"    # [I
    .param p3, "i"    # I
    .param p4, "p"    # Ljava/lang/StringBuilder;

    .line 277
    move-object/from16 v0, p4

    move/from16 v1, p3

    .line 278
    .local v1, "ret":I
    shr-int/lit8 v2, p1, 0x10

    .line 279
    .local v2, "type":I
    const-string v3, "      center = "

    const-string v4, "\n    "

    const-string v5, "      tileMode = "

    const-string v6, "],\n"

    const-string v7, "      stops = "

    const-string v8, "      colors = "

    const-string v9, ", "

    const-string v10, "["

    const-string v11, ",\n"

    packed-switch v2, :pswitch_data_2de

    .line 373
    const-string v3, "GRADIENT_??????!!!!"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2dc

    .line 346
    :pswitch_22
    const-string v4, "    SweepGradient(\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "ret":I
    .local v4, "ret":I
    aget v1, p2, v1

    .line 348
    .local v1, "len":I
    const/4 v5, 0x0

    .line 349
    .local v5, "colors":[I
    if-lez v1, :cond_3e

    .line 350
    new-array v5, v1, [I

    .line 351
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_31
    array-length v12, v5

    if-ge v6, v12, :cond_3e

    .line 352
    add-int/lit8 v12, v4, 0x1

    .end local v4    # "ret":I
    .local v12, "ret":I
    aget v4, p2, v4

    aput v4, v5, v6

    .line 351
    add-int/lit8 v6, v6, 0x1

    move v4, v12

    goto :goto_31

    .line 356
    .end local v6    # "j":I
    .end local v12    # "ret":I
    .restart local v4    # "ret":I
    :cond_3e
    add-int/lit8 v6, v4, 0x1

    .end local v4    # "ret":I
    .local v6, "ret":I
    aget v1, p2, v4

    .line 357
    const/4 v4, 0x0

    .line 358
    .local v4, "stops":[Ljava/lang/String;
    if-lez v1, :cond_59

    .line 359
    new-array v4, v1, [Ljava/lang/String;

    .line 360
    const/4 v12, 0x0

    .local v12, "j":I
    :goto_48
    array-length v13, v4

    if-ge v12, v13, :cond_59

    .line 361
    add-int/lit8 v13, v6, 0x1

    .end local v6    # "ret":I
    .local v13, "ret":I
    aget v6, p2, v6

    invoke-static {v6}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v12

    .line 360
    add-int/lit8 v12, v12, 0x1

    move v6, v13

    goto :goto_48

    .line 364
    .end local v12    # "j":I
    .end local v13    # "ret":I
    .restart local v6    # "ret":I
    :cond_59
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->colorInt([I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 365
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "ret":I
    .local v7, "ret":I
    aget v6, p2, v6

    invoke-static {v6}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v6, v7, 0x1

    .end local v7    # "ret":I
    .restart local v6    # "ret":I
    aget v7, p2, v7

    .line 369
    invoke-static {v7}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "],\n    "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 368
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    .end local v1    # "len":I
    .end local v4    # "stops":[Ljava/lang/String;
    .end local v5    # "colors":[I
    move v1, v6

    goto/16 :goto_2dc

    .line 314
    .end local v6    # "ret":I
    .local v1, "ret":I
    :pswitch_d5
    const-string v12, "    RadialGradient(\n"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    add-int/lit8 v12, v1, 0x1

    .end local v1    # "ret":I
    .local v12, "ret":I
    aget v1, p2, v1

    .line 316
    .local v1, "len":I
    const/4 v13, 0x0

    .line 317
    .local v13, "colors":[I
    if-lez v1, :cond_f1

    .line 318
    new-array v13, v1, [I

    .line 319
    const/4 v14, 0x0

    .local v14, "j":I
    :goto_e4
    array-length v15, v13

    if-ge v14, v15, :cond_f1

    .line 320
    add-int/lit8 v15, v12, 0x1

    .end local v12    # "ret":I
    .local v15, "ret":I
    aget v12, p2, v12

    aput v12, v13, v14

    .line 319
    add-int/lit8 v14, v14, 0x1

    move v12, v15

    goto :goto_e4

    .line 324
    .end local v14    # "j":I
    .end local v15    # "ret":I
    .restart local v12    # "ret":I
    :cond_f1
    add-int/lit8 v14, v12, 0x1

    .end local v12    # "ret":I
    .local v14, "ret":I
    aget v1, p2, v12

    .line 325
    const/4 v12, 0x0

    .line 326
    .local v12, "stops":[Ljava/lang/String;
    if-lez v1, :cond_110

    .line 327
    new-array v12, v1, [Ljava/lang/String;

    .line 328
    const/4 v15, 0x0

    .local v15, "j":I
    :goto_fb
    move/from16 v16, v1

    .end local v1    # "len":I
    .local v16, "len":I
    array-length v1, v12

    if-ge v15, v1, :cond_112

    .line 329
    add-int/lit8 v1, v14, 0x1

    .end local v14    # "ret":I
    .local v1, "ret":I
    aget v14, p2, v14

    invoke-static {v14}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v15

    .line 328
    add-int/lit8 v15, v15, 0x1

    move v14, v1

    move/from16 v1, v16

    goto :goto_fb

    .line 326
    .end local v15    # "j":I
    .end local v16    # "len":I
    .local v1, "len":I
    .restart local v14    # "ret":I
    :cond_110
    move/from16 v16, v1

    .line 333
    .end local v1    # "len":I
    .restart local v16    # "len":I
    :cond_112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v13}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->colorInt([I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v12}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v14, 0x1

    .end local v14    # "ret":I
    .local v3, "ret":I
    aget v7, p2, v14

    invoke-static {v7}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v7, v3, 0x1

    .end local v3    # "ret":I
    .restart local v7    # "ret":I
    aget v3, p2, v3

    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    const-string v1, "      radius ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v7, 0x1

    .end local v7    # "ret":I
    .restart local v3    # "ret":I
    aget v6, p2, v7

    invoke-static {v6}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    add-int/lit8 v1, v3, 0x1

    .end local v3    # "ret":I
    .local v1, "ret":I
    aget v3, p2, v3

    .line 341
    .local v3, "tileMode":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    .end local v3    # "tileMode":I
    .end local v12    # "stops":[Ljava/lang/String;
    .end local v13    # "colors":[I
    .end local v16    # "len":I
    goto/16 :goto_2dc

    .line 282
    :pswitch_1ce
    const-string v3, "    LinearGradient(\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "ret":I
    .local v3, "ret":I
    aget v1, p2, v1

    .line 284
    .local v1, "len":I
    const/4 v12, 0x0

    .line 285
    .local v12, "colors":[I
    if-lez v1, :cond_1ea

    .line 286
    new-array v12, v1, [I

    .line 287
    const/4 v13, 0x0

    .local v13, "j":I
    :goto_1dd
    array-length v14, v12

    if-ge v13, v14, :cond_1ea

    .line 288
    add-int/lit8 v14, v3, 0x1

    .end local v3    # "ret":I
    .restart local v14    # "ret":I
    aget v3, p2, v3

    aput v3, v12, v13

    .line 287
    add-int/lit8 v13, v13, 0x1

    move v3, v14

    goto :goto_1dd

    .line 291
    .end local v13    # "j":I
    .end local v14    # "ret":I
    .restart local v3    # "ret":I
    :cond_1ea
    add-int/lit8 v13, v3, 0x1

    .end local v3    # "ret":I
    .local v13, "ret":I
    aget v1, p2, v3

    .line 292
    const/4 v3, 0x0

    .line 293
    .local v3, "stops":[Ljava/lang/String;
    if-lez v1, :cond_205

    .line 294
    new-array v3, v1, [Ljava/lang/String;

    .line 295
    const/4 v14, 0x0

    .local v14, "j":I
    :goto_1f4
    array-length v15, v3

    if-ge v14, v15, :cond_205

    .line 296
    add-int/lit8 v15, v13, 0x1

    .end local v13    # "ret":I
    .local v15, "ret":I
    aget v13, p2, v13

    invoke-static {v13}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v3, v14

    .line 295
    add-int/lit8 v14, v14, 0x1

    move v13, v15

    goto :goto_1f4

    .line 300
    .end local v14    # "j":I
    .end local v15    # "ret":I
    .restart local v13    # "ret":I
    :cond_205
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v12}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->colorInt([I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    const-string v7, "      start = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v8, v13, 0x1

    .end local v13    # "ret":I
    .local v8, "ret":I
    aget v11, p2, v13

    invoke-static {v11}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v11, v8, 0x1

    .end local v8    # "ret":I
    .local v11, "ret":I
    aget v8, p2, v8

    invoke-static {v8}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    const-string v7, "      end = "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v8, v11, 0x1

    .end local v11    # "ret":I
    .restart local v8    # "ret":I
    aget v10, p2, v11

    invoke-static {v10}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v9, v8, 0x1

    .end local v8    # "ret":I
    .local v9, "ret":I
    aget v8, p2, v8

    invoke-static {v8}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    add-int/lit8 v6, v9, 0x1

    .end local v9    # "ret":I
    .restart local v6    # "ret":I
    aget v7, p2, v9

    .line 309
    .local v7, "tileMode":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    .end local v1    # "len":I
    .end local v3    # "stops":[Ljava/lang/String;
    .end local v7    # "tileMode":I
    .end local v12    # "colors":[I
    move v1, v6

    .line 377
    .end local v6    # "ret":I
    .local v1, "ret":I
    :goto_2dc
    return v1

    nop

    :pswitch_data_2de
    .packed-switch 0x0
        :pswitch_1ce
        :pswitch_d5
        :pswitch_22
    .end packed-switch
.end method

.method blacklist callSetGradient(I[IILcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;)I
    .registers 24
    .param p1, "cmd"    # I
    .param p2, "array"    # [I
    .param p3, "i"    # I
    .param p4, "p"    # Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;

    .line 381
    move/from16 v0, p3

    .line 382
    .local v0, "ret":I
    shr-int/lit8 v1, p1, 0x10

    .line 384
    .local v1, "gradientType":I
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "ret":I
    .local v2, "ret":I
    aget v0, p2, v0

    .line 385
    .local v0, "len":I
    const/4 v3, 0x0

    .line 386
    .local v3, "colors":[I
    if-lez v0, :cond_1d

    .line 387
    new-array v3, v0, [I

    .line 388
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_e
    array-length v5, v3

    if-ge v4, v5, :cond_1b

    .line 389
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "ret":I
    .local v5, "ret":I
    aget v2, p2, v2

    aput v2, v3, v4

    .line 388
    add-int/lit8 v4, v4, 0x1

    move v2, v5

    goto :goto_e

    .end local v5    # "ret":I
    .restart local v2    # "ret":I
    :cond_1b
    move-object v11, v3

    goto :goto_1e

    .line 386
    .end local v4    # "j":I
    :cond_1d
    move-object v11, v3

    .line 392
    .end local v3    # "colors":[I
    .local v11, "colors":[I
    :goto_1e
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "ret":I
    .local v3, "ret":I
    aget v0, p2, v2

    .line 393
    const/4 v2, 0x0

    .line 394
    .local v2, "stops":[F
    if-lez v0, :cond_39

    .line 395
    new-array v2, v0, [F

    .line 396
    const/4 v4, 0x0

    .restart local v4    # "j":I
    :goto_28
    array-length v5, v11

    if-ge v4, v5, :cond_39

    .line 397
    add-int/lit8 v5, v3, 0x1

    .end local v3    # "ret":I
    .restart local v5    # "ret":I
    aget v3, p2, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    aput v3, v2, v4

    .line 396
    add-int/lit8 v4, v4, 0x1

    move v3, v5

    goto :goto_28

    .line 401
    .end local v4    # "j":I
    .end local v5    # "ret":I
    .restart local v3    # "ret":I
    :cond_39
    if-nez v11, :cond_3c

    .line 402
    return v3

    .line 405
    :cond_3c
    packed-switch v1, :pswitch_data_be

    move-object/from16 v12, p4

    goto/16 :goto_bd

    .line 428
    :pswitch_43
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "ret":I
    .local v4, "ret":I
    aget v3, p2, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 429
    .local v3, "centerX":F
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "ret":I
    .restart local v5    # "ret":I
    aget v4, p2, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 430
    .local v4, "centerY":F
    move-object/from16 v12, p4

    invoke-interface {v12, v11, v2, v3, v4}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setSweepGradient([I[FFF)V

    move v3, v5

    goto/16 :goto_bd

    .line 419
    .end local v4    # "centerY":F
    .end local v5    # "ret":I
    .local v3, "ret":I
    :pswitch_5b
    move-object/from16 v12, p4

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "ret":I
    .local v4, "ret":I
    aget v3, p2, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 420
    .local v10, "centerX":F
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "ret":I
    .restart local v3    # "ret":I
    aget v4, p2, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 421
    .local v13, "centerY":F
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "ret":I
    .restart local v4    # "ret":I
    aget v3, p2, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    .line 422
    .local v14, "radius":F
    add-int/lit8 v15, v4, 0x1

    .end local v4    # "ret":I
    .local v15, "ret":I
    aget v16, p2, v4

    .line 423
    .local v16, "tileMode":I
    move-object/from16 v3, p4

    move-object v4, v11

    move-object v5, v2

    move v6, v10

    move v7, v13

    move v8, v14

    move/from16 v9, v16

    invoke-interface/range {v3 .. v9}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setRadialGradient([I[FFFFI)V

    .line 426
    .end local v10    # "centerX":F
    .end local v13    # "centerY":F
    .end local v14    # "radius":F
    .end local v16    # "tileMode":I
    move v3, v15

    goto :goto_bd

    .line 408
    .end local v15    # "ret":I
    .restart local v3    # "ret":I
    :pswitch_87
    move-object/from16 v12, p4

    add-int/lit8 v4, v3, 0x1

    .end local v3    # "ret":I
    .restart local v4    # "ret":I
    aget v3, p2, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 409
    .local v13, "startX":F
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "ret":I
    .restart local v3    # "ret":I
    aget v4, p2, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    .line 410
    .local v14, "startY":F
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "ret":I
    .restart local v4    # "ret":I
    aget v3, p2, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v15

    .line 411
    .local v15, "endX":F
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "ret":I
    .restart local v3    # "ret":I
    aget v4, p2, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v16

    .line 412
    .local v16, "endY":F
    add-int/lit8 v17, v3, 0x1

    .end local v3    # "ret":I
    .local v17, "ret":I
    aget v18, p2, v3

    .line 413
    .local v18, "tileMode":I
    move-object/from16 v3, p4

    move-object v4, v11

    move-object v5, v2

    move v6, v13

    move v7, v14

    move v8, v15

    move/from16 v9, v16

    move/from16 v10, v18

    invoke-interface/range {v3 .. v10}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintChanges;->setLinearGradient([I[FFFFFI)V

    .line 417
    .end local v13    # "startX":F
    .end local v14    # "startY":F
    .end local v15    # "endX":F
    .end local v16    # "endY":F
    .end local v18    # "tileMode":I
    move/from16 v3, v17

    .line 434
    .end local v17    # "ret":I
    .restart local v3    # "ret":I
    :goto_bd
    return v3

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_87
        :pswitch_5b
        :pswitch_43
    .end packed-switch
.end method

.method public blacklist clear(J)V
    .registers 3
    .param p1, "mask"    # J

    .line 807
    return-void
.end method

.method public blacklist readBundle(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 6
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 445
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v0

    .line 446
    .local v0, "len":I
    if-lez v0, :cond_22

    const/16 v1, 0x400

    if-gt v0, v1, :cond_22

    .line 449
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    .line 450
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_f
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1f

    .line 451
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v3

    aput v3, v2, v1

    .line 450
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 453
    .end local v1    # "i":I
    :cond_1f
    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 454
    return-void

    .line 447
    :cond_22
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "buffer corrupt paint len = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist registerVars(Lcom/android/internal/widget/remotecompose/core/RemoteContext;Lcom/android/internal/widget/remotecompose/core/VariableSupport;)V
    .registers 8
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;
    .param p2, "support"    # Lcom/android/internal/widget/remotecompose/core/VariableSupport;

    .line 887
    const/4 v0, 0x0

    .line 888
    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-ge v0, v1, :cond_4b

    .line 889
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .local v2, "i":I
    aget v0, v1, v0

    .line 890
    .local v0, "cmd":I
    const v1, 0xffff

    and-int/2addr v1, v0

    .line 891
    .local v1, "type":I
    packed-switch v1, :pswitch_data_4c

    :pswitch_12
    goto :goto_49

    .line 902
    :pswitch_13
    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "i":I
    .local v4, "i":I
    aget v2, v3, v2

    invoke-virtual {p1, v2, p2}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 903
    move v0, v4

    goto :goto_4a

    .line 922
    .end local v4    # "i":I
    .restart local v2    # "i":I
    :pswitch_1e
    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v3, v2, v4}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->callPrintGradient(I[IILjava/lang/StringBuilder;)I

    move-result v2

    move v0, v2

    goto :goto_4a

    .line 918
    :pswitch_2b
    goto :goto_49

    .line 909
    :pswitch_2c
    add-int/lit8 v2, v2, 0x1

    .line 910
    move v0, v2

    goto :goto_4a

    .line 896
    :pswitch_30
    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "i":I
    .restart local v4    # "i":I
    aget v2, v3, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 897
    .local v2, "v":F
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_47

    .line 898
    invoke-static {v2}, Lcom/android/internal/widget/remotecompose/core/operations/Utils;->idFromNan(F)I

    move-result v3

    invoke-virtual {p1, v3, p2}, Lcom/android/internal/widget/remotecompose/core/RemoteContext;->listensTo(ILcom/android/internal/widget/remotecompose/core/VariableSupport;)V

    .line 925
    .end local v0    # "cmd":I
    .end local v1    # "type":I
    .end local v2    # "v":F
    :cond_47
    move v0, v4

    goto :goto_4a

    .end local v4    # "i":I
    .local v2, "i":I
    :goto_49
    move v0, v2

    .end local v2    # "i":I
    .local v0, "i":I
    :goto_4a
    goto :goto_1

    .line 926
    :cond_4b
    return-void

    :pswitch_data_4c
    .packed-switch 0x1
        :pswitch_30
        :pswitch_12
        :pswitch_12
        :pswitch_2c
        :pswitch_30
        :pswitch_30
        :pswitch_2b
        :pswitch_2b
        :pswitch_2c
        :pswitch_2b
        :pswitch_1e
        :pswitch_30
        :pswitch_2c
        :pswitch_2b
        :pswitch_2b
        :pswitch_2c
        :pswitch_2b
        :pswitch_2b
        :pswitch_13
    .end packed-switch
.end method

.method public blacklist reset()V
    .registers 2

    .line 810
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 811
    return-void
.end method

.method public blacklist setAlpha(F)V
    .registers 5
    .param p1, "alpha"    # F

    .line 744
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/16 v2, 0xc

    aput v2, v0, v1

    .line 745
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 746
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    aput v2, v0, v1

    .line 747
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 748
    return-void
.end method

.method public blacklist setAntiAlias(Z)V
    .registers 5
    .param p1, "aa"    # Z

    .line 802
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    shl-int/lit8 v2, p1, 0x10

    or-int/lit8 v2, v2, 0xe

    aput v2, v0, v1

    .line 803
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 804
    return-void
.end method

.method public blacklist setBlendMode(I)V
    .registers 5
    .param p1, "blendmode"    # I

    .line 789
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    shl-int/lit8 v2, p1, 0x10

    or-int/lit8 v2, v2, 0x12

    aput v2, v0, v1

    .line 790
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 791
    return-void
.end method

.method public blacklist setColor(I)V
    .registers 5
    .param p1, "color"    # I

    .line 691
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/4 v2, 0x4

    aput v2, v0, v1

    .line 692
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 693
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aput p1, v0, v1

    .line 694
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 695
    return-void
.end method

.method public blacklist setColorFilter(II)V
    .registers 6
    .param p1, "color"    # I
    .param p2, "mode"    # I

    .line 642
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    shl-int/lit8 v2, p2, 0x10

    or-int/lit8 v2, v2, 0xd

    aput v2, v0, v1

    .line 643
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 644
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aput p1, v0, v1

    .line 645
    return-void
.end method

.method public blacklist setColorId(I)V
    .registers 5
    .param p1, "color"    # I

    .line 702
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/16 v2, 0x13

    aput v2, v0, v1

    .line 703
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 704
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aput p1, v0, v1

    .line 705
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 706
    return-void
.end method

.method public blacklist setFilterBitmap(Z)V
    .registers 5
    .param p1, "filter"    # Z

    .line 776
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-eqz p1, :cond_9

    const/high16 v2, 0x10000

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    or-int/lit8 v2, v2, 0x11

    aput v2, v0, v1

    .line 777
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 778
    return-void
.end method

.method public blacklist setLinearGradient([I[FFFFFI)V
    .registers 15
    .param p1, "colors"    # [I
    .param p2, "stops"    # [F
    .param p3, "startX"    # F
    .param p4, "startY"    # F
    .param p5, "endX"    # F
    .param p6, "endY"    # F
    .param p7, "tileMode"    # I

    .line 544
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 546
    .local v0, "startPos":I
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/16 v3, 0xb

    aput v3, v1, v2

    .line 547
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/4 v3, 0x0

    if-nez p1, :cond_1b

    move v4, v3

    goto :goto_1c

    :cond_1b
    array-length v4, p1

    :goto_1c
    move v5, v4

    .local v5, "len":I
    aput v4, v1, v2

    .line 548
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_20
    if-ge v1, v5, :cond_31

    .line 549
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aget v6, p1, v1

    aput v6, v2, v4

    .line 548
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 552
    .end local v1    # "i":I
    :cond_31
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-nez p2, :cond_3c

    goto :goto_3d

    :cond_3c
    array-length v3, p2

    :goto_3d
    move v4, v3

    .end local v5    # "len":I
    .local v4, "len":I
    aput v3, v1, v2

    .line 553
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_41
    if-ge v1, v4, :cond_56

    .line 554
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aget v5, p2, v1

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    aput v5, v2, v3

    .line 553
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 556
    .end local v1    # "i":I
    :cond_56
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 557
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 558
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 559
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 560
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aput p7, v1, v2

    .line 561
    return-void
.end method

.method public blacklist setRadialGradient([I[FFFFI)V
    .registers 14
    .param p1, "colors"    # [I
    .param p2, "stops"    # [F
    .param p3, "centerX"    # F
    .param p4, "centerY"    # F
    .param p5, "radius"    # F
    .param p6, "tileMode"    # I

    .line 616
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 618
    .local v0, "startPos":I
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const v3, 0x1000b

    aput v3, v1, v2

    .line 619
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/4 v3, 0x0

    if-nez p1, :cond_1c

    move v4, v3

    goto :goto_1d

    :cond_1c
    array-length v4, p1

    :goto_1d
    move v5, v4

    .local v5, "len":I
    aput v4, v1, v2

    .line 620
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_21
    if-ge v1, v5, :cond_32

    .line 621
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aget v6, p1, v1

    aput v6, v2, v4

    .line 620
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 623
    .end local v1    # "i":I
    :cond_32
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-nez p2, :cond_3d

    goto :goto_3e

    :cond_3d
    array-length v3, p2

    :goto_3e
    move v4, v3

    .end local v5    # "len":I
    .local v4, "len":I
    aput v3, v1, v2

    .line 625
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_42
    if-ge v1, v4, :cond_57

    .line 626
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aget v5, p2, v1

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    aput v5, v2, v3

    .line 625
    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    .line 628
    .end local v1    # "i":I
    :cond_57
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 629
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 630
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 631
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aput p6, v1, v2

    .line 633
    return-void
.end method

.method public blacklist setShader(I)V
    .registers 5
    .param p1, "shaderId"    # I

    .line 734
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/16 v2, 0x9

    aput v2, v0, v1

    .line 735
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 736
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aput p1, v0, v1

    .line 737
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 738
    return-void
.end method

.method public blacklist setStrokeCap(I)V
    .registers 5
    .param p1, "cap"    # I

    .line 716
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    shl-int/lit8 v2, p1, 0x10

    or-int/lit8 v2, v2, 0x7

    aput v2, v0, v1

    .line 717
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 718
    return-void
.end method

.method public blacklist setStrokeJoin(I)V
    .registers 5
    .param p1, "join"    # I

    .line 771
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    shl-int/lit8 v2, p1, 0x10

    or-int/lit8 v2, v2, 0xf

    aput v2, v0, v1

    .line 772
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 773
    return-void
.end method

.method public blacklist setStrokeMiter(F)V
    .registers 5
    .param p1, "miter"    # F

    .line 758
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/4 v2, 0x6

    aput v2, v0, v1

    .line 759
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 760
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    aput v2, v0, v1

    .line 761
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 762
    return-void
.end method

.method public blacklist setStrokeWidth(F)V
    .registers 5
    .param p1, "width"    # F

    .line 680
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/4 v2, 0x5

    aput v2, v0, v1

    .line 681
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 682
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    aput v2, v0, v1

    .line 683
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 684
    return-void
.end method

.method public blacklist setStyle(I)V
    .registers 5
    .param p1, "style"    # I

    .line 725
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    shl-int/lit8 v2, p1, 0x10

    or-int/lit8 v2, v2, 0x8

    aput v2, v0, v1

    .line 726
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 727
    return-void
.end method

.method public blacklist setSweepGradient([I[FFF)V
    .registers 12
    .param p1, "colors"    # [I
    .param p2, "stops"    # [F
    .param p3, "centerX"    # F
    .param p4, "centerY"    # F

    .line 578
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 580
    .local v0, "startPos":I
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const v3, 0x2000b

    aput v3, v1, v2

    .line 581
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/4 v3, 0x0

    if-nez p1, :cond_1c

    move v4, v3

    goto :goto_1d

    :cond_1c
    array-length v4, p1

    :goto_1d
    move v5, v4

    .local v5, "len":I
    aput v4, v1, v2

    .line 582
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_21
    if-ge v1, v5, :cond_32

    .line 583
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aget v6, p1, v1

    aput v6, v2, v4

    .line 582
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 586
    .end local v1    # "i":I
    :cond_32
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-nez p2, :cond_3d

    goto :goto_3e

    :cond_3d
    array-length v3, p2

    :goto_3e
    move v4, v3

    .end local v5    # "len":I
    .local v4, "len":I
    aput v3, v1, v2

    .line 587
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_42
    if-ge v1, v4, :cond_57

    .line 588
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aget v5, p2, v1

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    aput v5, v2, v3

    .line 587
    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    .line 590
    .end local v1    # "i":I
    :cond_57
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 591
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    aput v3, v1, v2

    .line 592
    return-void
.end method

.method public blacklist setTextSize(F)V
    .registers 7
    .param p1, "size"    # F

    .line 653
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 654
    .local v0, "p":I
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    const/4 v3, 0x1

    aput v3, v1, v2

    .line 655
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 656
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    aput v4, v1, v2

    .line 657
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    .line 658
    return-void
.end method

.method public blacklist setTextStyle(IIZ)V
    .registers 8
    .param p1, "fontType"    # I
    .param p2, "weight"    # I
    .param p3, "italic"    # Z

    .line 666
    and-int/lit16 v0, p2, 0x3ff

    if-eqz p3, :cond_7

    const/16 v1, 0x800

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    or-int/2addr v0, v1

    .line 667
    .local v0, "style":I
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    shl-int/lit8 v3, v0, 0x10

    or-int/lit8 v3, v3, 0x10

    aput v3, v1, v2

    .line 668
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    aput p1, v1, v2

    .line 669
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 11

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 183
    .local v0, "ret":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 184
    .local v1, "i":I
    :goto_8
    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-ge v1, v2, :cond_240

    .line 185
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v3, v1, 0x1

    .end local v1    # "i":I
    .local v3, "i":I
    aget v1, v2, v1

    .line 186
    .local v1, "cmd":I
    const v2, 0xffff

    and-int/2addr v2, v1

    .line 187
    .local v2, "type":I
    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v2, :pswitch_data_246

    :pswitch_1b
    goto/16 :goto_237

    .line 209
    :pswitch_1d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    ColorId(["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .local v6, "i":I
    aget v3, v5, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    goto/16 :goto_238

    .line 251
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :pswitch_41
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    BlendMode("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x10

    invoke-static {v5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->blendModeString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    goto/16 :goto_237

    .line 255
    :pswitch_5f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "    FilterBitmap("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    shr-int/lit8 v7, v1, 0x10

    if-eqz v7, :cond_6f

    move v4, v5

    :cond_6f
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    goto/16 :goto_237

    .line 196
    :pswitch_7c
    shr-int/lit8 v6, v1, 0x10

    .line 197
    .local v6, "style":I
    and-int/lit16 v7, v6, 0x3ff

    .line 198
    .local v7, "weight":I
    shr-int/lit8 v8, v6, 0xa

    if-lez v8, :cond_85

    move v4, v5

    .line 199
    .local v4, "italic":Z
    :cond_85
    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v8, v3, 0x1

    .end local v3    # "i":I
    .local v8, "i":I
    aget v3, v5, v3

    .line 200
    .local v3, "font_type":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "    TypeFace("

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, ", "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    .end local v3    # "font_type":I
    .end local v4    # "italic":Z
    .end local v6    # "style":I
    .end local v7    # "weight":I
    move v6, v8

    goto/16 :goto_238

    .line 260
    .end local v8    # "i":I
    .local v3, "i":I
    :pswitch_b6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    StrokeJoin("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x10

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    goto/16 :goto_237

    .line 264
    :pswitch_d0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    AntiAlias("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x10

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    goto/16 :goto_237

    .line 232
    :pswitch_ea
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    ColorFilter(color="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .local v6, "i":I
    aget v3, v5, v3

    .line 233
    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->colorInt(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    shr-int/lit8 v4, v1, 0x10

    .line 234
    invoke-static {v4}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->blendModeString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 232
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    goto/16 :goto_238

    .line 242
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :pswitch_11c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    Alpha("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .restart local v6    # "i":I
    aget v3, v5, v3

    .line 243
    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 242
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    goto/16 :goto_238

    .line 268
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :pswitch_13e
    iget-object v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    invoke-virtual {p0, v1, v4, v3, v0}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->callPrintGradient(I[IILjava/lang/StringBuilder;)I

    move-result v3

    move v6, v3

    goto/16 :goto_238

    .line 247
    :pswitch_147
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    ImageFilterQuality("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x10

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    goto/16 :goto_237

    .line 238
    :pswitch_161
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    Shader("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .restart local v6    # "i":I
    aget v3, v5, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    goto/16 :goto_238

    .line 228
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :pswitch_17f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    Style("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x10

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    goto/16 :goto_237

    .line 223
    :pswitch_199
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    StrokeCap("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x10

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    goto/16 :goto_237

    .line 218
    :pswitch_1b3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    StrokeMiter("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .restart local v6    # "i":I
    aget v3, v5, v3

    .line 219
    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 218
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    goto :goto_238

    .line 213
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :pswitch_1d4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    StrokeWidth("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .restart local v6    # "i":I
    aget v3, v5, v3

    .line 214
    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 213
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    goto :goto_238

    .line 205
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :pswitch_1f5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    Color("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .restart local v6    # "i":I
    aget v3, v5, v3

    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->colorInt(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    goto :goto_238

    .line 190
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :pswitch_216
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    TextSize("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .restart local v6    # "i":I
    aget v3, v5, v3

    .line 191
    invoke-static {v3}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->asFloatStr(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 190
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    goto :goto_238

    .line 271
    .end local v6    # "i":I
    .restart local v3    # "i":I
    :goto_237
    move v6, v3

    .end local v3    # "i":I
    .restart local v6    # "i":I
    :goto_238
    const-string v3, "),\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    .end local v1    # "cmd":I
    .end local v2    # "type":I
    move v1, v6

    goto/16 :goto_8

    .line 273
    .end local v6    # "i":I
    .local v1, "i":I
    :cond_240
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    nop

    :pswitch_data_246
    .packed-switch 0x1
        :pswitch_216
        :pswitch_1b
        :pswitch_1b
        :pswitch_1f5
        :pswitch_1d4
        :pswitch_1b3
        :pswitch_199
        :pswitch_17f
        :pswitch_161
        :pswitch_147
        :pswitch_13e
        :pswitch_11c
        :pswitch_ea
        :pswitch_d0
        :pswitch_b6
        :pswitch_7c
        :pswitch_5f
        :pswitch_41
        :pswitch_1d
    .end packed-switch
.end method

.method blacklist updateFloatsInGradient(I[I[IILcom/android/internal/widget/remotecompose/core/RemoteContext;)I
    .registers 13
    .param p1, "cmd"    # I
    .param p2, "out"    # [I
    .param p3, "array"    # [I
    .param p4, "i"    # I
    .param p5, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 994
    move v0, p4

    .line 995
    .local v0, "ret":I
    shr-int/lit8 v1, p1, 0x10

    .line 996
    .local v1, "type":I
    packed-switch v1, :pswitch_data_ee

    .line 1086
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "gradient type unknown"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_ed

    .line 1059
    :pswitch_f
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "ret":I
    .local v2, "ret":I
    aget v0, p3, v0

    .line 1060
    .local v0, "len":I
    const/4 v3, 0x0

    .line 1061
    .local v3, "colors":[I
    if-lez v0, :cond_26

    .line 1062
    new-array v3, v0, [I

    .line 1063
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_19
    array-length v5, v3

    if-ge v4, v5, :cond_26

    .line 1064
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "ret":I
    .local v5, "ret":I
    aget v2, p3, v2

    aput v2, v3, v4

    .line 1063
    add-int/lit8 v4, v4, 0x1

    move v2, v5

    goto :goto_19

    .line 1068
    .end local v4    # "j":I
    .end local v5    # "ret":I
    .restart local v2    # "ret":I
    :cond_26
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "ret":I
    .local v4, "ret":I
    aget v0, p3, v2

    .line 1069
    const/4 v2, 0x0

    .line 1070
    .local v2, "stops":[F
    if-lez v0, :cond_40

    .line 1071
    new-array v2, v0, [F

    .line 1072
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_30
    array-length v6, v2

    if-ge v5, v6, :cond_40

    .line 1073
    aget v6, p3, v4

    invoke-direct {p0, v6, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v6

    aput v6, p2, v4

    .line 1074
    add-int/lit8 v4, v4, 0x1

    .line 1072
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 1079
    .end local v5    # "j":I
    :cond_40
    aget v5, p3, v4

    invoke-direct {p0, v5, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v5

    aput v5, p2, v4

    .line 1080
    add-int/lit8 v4, v4, 0x1

    .line 1081
    aget v5, p3, v4

    invoke-direct {p0, v5, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v5

    aput v5, p2, v4

    .line 1082
    nop

    .end local v0    # "len":I
    .end local v2    # "stops":[F
    .end local v3    # "colors":[I
    add-int/lit8 v0, v4, 0x1

    .line 1084
    .end local v4    # "ret":I
    .local v0, "ret":I
    goto/16 :goto_ed

    .line 1029
    :pswitch_57
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "ret":I
    .local v2, "ret":I
    aget v0, p3, v0

    .line 1030
    .local v0, "len":I
    if-lez v0, :cond_65

    .line 1031
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_5e
    if-ge v3, v0, :cond_65

    .line 1032
    add-int/lit8 v2, v2, 0x1

    .line 1031
    add-int/lit8 v3, v3, 0x1

    goto :goto_5e

    .line 1035
    .end local v3    # "j":I
    :cond_65
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "ret":I
    .local v3, "ret":I
    aget v0, p3, v2

    .line 1036
    if-lez v0, :cond_7b

    .line 1037
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_6c
    if-ge v2, v0, :cond_7b

    .line 1038
    aget v4, p3, v3

    invoke-direct {p0, v4, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v4

    aput v4, p2, v3

    .line 1039
    add-int/lit8 v3, v3, 0x1

    .line 1037
    add-int/lit8 v2, v2, 0x1

    goto :goto_6c

    .line 1045
    .end local v2    # "j":I
    :cond_7b
    aget v2, p3, v3

    invoke-direct {p0, v2, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    aput v2, p2, v3

    .line 1046
    add-int/lit8 v3, v3, 0x1

    .line 1047
    aget v2, p3, v3

    invoke-direct {p0, v2, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    aput v2, p2, v3

    .line 1048
    add-int/lit8 v3, v3, 0x1

    .line 1050
    aget v2, p3, v3

    invoke-direct {p0, v2, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    aput v2, p2, v3

    .line 1051
    add-int/lit8 v3, v3, 0x1

    .line 1052
    nop

    .end local v0    # "len":I
    add-int/lit8 v0, v3, 0x1

    .line 1056
    .end local v3    # "ret":I
    .local v0, "ret":I
    goto :goto_ed

    .line 998
    :pswitch_9d
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "ret":I
    .local v2, "ret":I
    aget v0, p3, v0

    .line 999
    .local v0, "len":I
    if-lez v0, :cond_ab

    .line 1000
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_a4
    if-ge v3, v0, :cond_ab

    .line 1001
    add-int/lit8 v2, v2, 0x1

    .line 1000
    add-int/lit8 v3, v3, 0x1

    goto :goto_a4

    .line 1004
    .end local v3    # "j":I
    :cond_ab
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "ret":I
    .local v3, "ret":I
    aget v0, p3, v2

    .line 1006
    if-lez v0, :cond_c1

    .line 1007
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_b2
    if-ge v2, v0, :cond_c1

    .line 1008
    aget v4, p3, v3

    invoke-direct {p0, v4, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v4

    aput v4, p2, v3

    .line 1009
    add-int/lit8 v3, v3, 0x1

    .line 1007
    add-int/lit8 v2, v2, 0x1

    goto :goto_b2

    .line 1013
    .end local v2    # "j":I
    :cond_c1
    aget v2, p3, v3

    invoke-direct {p0, v2, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    aput v2, p2, v3

    .line 1014
    add-int/lit8 v3, v3, 0x1

    .line 1015
    aget v2, p3, v3

    invoke-direct {p0, v2, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    aput v2, p2, v3

    .line 1016
    add-int/lit8 v3, v3, 0x1

    .line 1019
    aget v2, p3, v3

    invoke-direct {p0, v2, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    aput v2, p2, v3

    .line 1020
    add-int/lit8 v3, v3, 0x1

    .line 1021
    aget v2, p3, v3

    invoke-direct {p0, v2, p5}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    aput v2, p2, v3

    .line 1022
    add-int/lit8 v3, v3, 0x1

    .line 1023
    nop

    .end local v0    # "len":I
    add-int/lit8 v0, v3, 0x1

    .line 1026
    .end local v3    # "ret":I
    .local v0, "ret":I
    nop

    .line 1090
    :goto_ed
    return v0

    :pswitch_data_ee
    .packed-switch 0x0
        :pswitch_9d
        :pswitch_57
        :pswitch_f
    .end packed-switch
.end method

.method public blacklist updateVariables(Lcom/android/internal/widget/remotecompose/core/RemoteContext;)V
    .registers 11
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/RemoteContext;

    .line 933
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    if-nez v0, :cond_10

    .line 934
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    goto :goto_1b

    .line 936
    :cond_10
    iget-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 938
    :goto_1b
    const/4 v0, 0x0

    .line 939
    .local v0, "i":I
    :goto_1c
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-ge v0, v1, :cond_63

    .line 940
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    add-int/lit8 v8, v0, 0x1

    .end local v0    # "i":I
    .local v8, "i":I
    aget v0, v1, v0

    .line 941
    .local v0, "cmd":I
    const v1, 0xffff

    and-int/2addr v1, v0

    .line 942
    .local v1, "type":I
    packed-switch v1, :pswitch_data_64

    :pswitch_2d
    goto :goto_61

    .line 951
    :pswitch_2e
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    aget v3, v3, v8

    invoke-direct {p0, v3, p1}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixColor(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v3

    aput v3, v2, v8

    .line 952
    add-int/lit8 v8, v8, 0x1

    .line 953
    move v0, v8

    goto :goto_62

    .line 971
    :pswitch_3e
    iget-object v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    iget-object v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    move-object v2, p0

    move v3, v0

    move v6, v8

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->updateFloatsInGradient(I[I[IILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v2

    move v0, v2

    .end local v8    # "i":I
    .local v2, "i":I
    goto :goto_62

    .line 967
    .end local v2    # "i":I
    .restart local v8    # "i":I
    :pswitch_4c
    goto :goto_61

    .line 958
    :pswitch_4d
    add-int/lit8 v8, v8, 0x1

    .line 959
    move v0, v8

    goto :goto_62

    .line 947
    :pswitch_51
    iget-object v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mOutArray:[I

    iget-object v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    aget v3, v3, v8

    invoke-direct {p0, v3, p1}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->fixFloatVar(ILcom/android/internal/widget/remotecompose/core/RemoteContext;)I

    move-result v3

    aput v3, v2, v8

    .line 948
    add-int/lit8 v8, v8, 0x1

    .line 949
    move v0, v8

    goto :goto_62

    .line 974
    .end local v0    # "cmd":I
    .end local v1    # "type":I
    :goto_61
    move v0, v8

    .end local v8    # "i":I
    .local v0, "i":I
    :goto_62
    goto :goto_1c

    .line 975
    :cond_63
    return-void

    :pswitch_data_64
    .packed-switch 0x1
        :pswitch_51
        :pswitch_2d
        :pswitch_2d
        :pswitch_4d
        :pswitch_51
        :pswitch_51
        :pswitch_4c
        :pswitch_4c
        :pswitch_4d
        :pswitch_4c
        :pswitch_3e
        :pswitch_51
        :pswitch_4d
        :pswitch_4c
        :pswitch_4c
        :pswitch_4d
        :pswitch_4c
        :pswitch_4c
        :pswitch_2e
    .end packed-switch
.end method

.method public blacklist writeBundle(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 4
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 438
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 439
    const/4 v0, 0x0

    .local v0, "index":I
    :goto_6
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mPos:I

    if-ge v0, v1, :cond_14

    .line 440
    iget-object v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->mArray:[I

    aget v1, v1, v0

    invoke-virtual {p1, v1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 439
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 442
    .end local v0    # "index":I
    :cond_14
    return-void
.end method
