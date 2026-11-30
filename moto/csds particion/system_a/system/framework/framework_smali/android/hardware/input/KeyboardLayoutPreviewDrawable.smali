.class final Landroid/hardware/input/KeyboardLayoutPreviewDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "KeyboardLayoutPreviewDrawable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;,
        Landroid/hardware/input/KeyboardLayoutPreviewDrawable$TypingKey;,
        Landroid/hardware/input/KeyboardLayoutPreviewDrawable$UnsureTypingKey;,
        Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey;,
        Landroid/hardware/input/KeyboardLayoutPreviewDrawable$KeyDrawable;,
        Landroid/hardware/input/KeyboardLayoutPreviewDrawable$GlyphDrawable;
    }
.end annotation


# static fields
.field private static final blacklist GRAVITY_BOTTOM:I = 0x8

.field private static final blacklist GRAVITY_LEFT:I = 0x1

.field private static final blacklist GRAVITY_RIGHT:I = 0x2

.field private static final blacklist GRAVITY_TOP:I = 0x4

.field private static final blacklist KEYBOARD_PADDING_IN_DP:I = 0xa

.field private static final blacklist KEYBOARD_RADIUS_IN_DP:I = 0xa

.field private static final blacklist KEY_PADDING_IN_DP:I = 0x3

.field private static final blacklist KEY_RADIUS_IN_DP:I = 0x5

.field private static final blacklist MAX_GLYPH_TEXT_SIZE_IN_SP:I = 0x14

.field private static final blacklist MIN_GLYPH_TEXT_SIZE_IN_SP:I = 0xa

.field private static final blacklist TAG:Ljava/lang/String; = "KeyboardLayoutPreview"

.field private static final blacklist TEXT_PADDING_IN_DP:I = 0x1


# instance fields
.field private final blacklist mHeight:I

.field private final blacklist mKeyDrawables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/hardware/input/KeyboardLayoutPreviewDrawable$KeyDrawable;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mKeyLayout:Landroid/hardware/input/PhysicalKeyLayout;

.field private final blacklist mKeyboardBackground:Landroid/graphics/RectF;

.field private final blacklist mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

.field private final blacklist mWidth:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smcreateFillPaint(I)Landroid/graphics/Paint;
    .registers 1

    invoke-static {p0}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->createFillPaint(I)Landroid/graphics/Paint;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smcreateGreyedOutPaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;
    .registers 1

    invoke-static {p0}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->createGreyedOutPaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smcreateTextPaint(IFLandroid/graphics/Typeface;)Landroid/graphics/Paint;
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->createTextPaint(IFLandroid/graphics/Typeface;)Landroid/graphics/Paint;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/hardware/input/PhysicalKeyLayout;II)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "keyLayout"    # Landroid/hardware/input/PhysicalKeyLayout;
    .param p3, "width"    # I
    .param p4, "height"    # I

    .line 68
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyDrawables:Ljava/util/List;

    .line 63
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyboardBackground:Landroid/graphics/RectF;

    .line 69
    iput p3, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mWidth:I

    .line 70
    iput p4, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mHeight:I

    .line 71
    new-instance v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;-><init>(Landroid/content/Context;Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider-IA;)V

    iput-object v0, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 72
    iput-object p2, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyLayout:Landroid/hardware/input/PhysicalKeyLayout;

    .line 73
    return-void
.end method

.method private static blacklist createFillPaint(I)Landroid/graphics/Paint;
    .registers 3
    .param p0, "color"    # I

    .line 529
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 530
    .local v0, "paint":Landroid/graphics/Paint;
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 531
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 532
    return-object v0
.end method

.method private static blacklist createGreyedOutPaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;
    .registers 3
    .param p0, "paint"    # Landroid/graphics/Paint;

    .line 536
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 537
    .local v0, "result":Landroid/graphics/Paint;
    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 538
    return-object v0
.end method

.method private static blacklist createTextPaint(IFLandroid/graphics/Typeface;)Landroid/graphics/Paint;
    .registers 5
    .param p0, "textColor"    # I
    .param p1, "textSize"    # F
    .param p2, "typeface"    # Landroid/graphics/Typeface;

    .line 520
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 521
    .local v0, "paint":Landroid/graphics/Paint;
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 522
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 523
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 524
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 525
    return-object v0
.end method


# virtual methods
.method public whitelist draw(Landroid/graphics/Canvas;)V
    .registers 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 172
    iget-object v0, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    invoke-static {v0}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetBackgroundRadius(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)F

    move-result v0

    .line 173
    .local v0, "keyboardRadius":F
    iget-object v1, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyboardBackground:Landroid/graphics/RectF;

    iget-object v2, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 174
    invoke-static {v2}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetBackgroundPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v2

    .line 173
    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 175
    iget-object v1, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyDrawables:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$KeyDrawable;

    .line 176
    .local v2, "key":Landroid/hardware/input/KeyboardLayoutPreviewDrawable$KeyDrawable;
    invoke-interface {v2, p1}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$KeyDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 177
    .end local v2    # "key":Landroid/hardware/input/KeyboardLayoutPreviewDrawable$KeyDrawable;
    goto :goto_17

    .line 178
    :cond_27
    return-void
.end method

.method public whitelist getIntrinsicHeight()I
    .registers 2

    .line 82
    iget v0, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mHeight:I

    return v0
.end method

.method public whitelist getIntrinsicWidth()I
    .registers 2

    .line 77
    iget v0, p0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mWidth:I

    return v0
.end method

.method public whitelist getOpacity()I
    .registers 2

    .line 192
    const/4 v0, -0x1

    return v0
.end method

.method protected whitelist onBoundsChange(Landroid/graphics/Rect;)V
    .registers 40
    .param p1, "bounds"    # Landroid/graphics/Rect;

    .line 87
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 88
    iget-object v1, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyDrawables:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 89
    iget-object v1, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyLayout:Landroid/hardware/input/PhysicalKeyLayout;

    invoke-virtual {v1}, Landroid/hardware/input/PhysicalKeyLayout;->getKeys()[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;

    move-result-object v1

    .line 90
    .local v1, "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    if-nez v1, :cond_13

    .line 91
    return-void

    .line 93
    :cond_13
    iget-object v2, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyLayout:Landroid/hardware/input/PhysicalKeyLayout;

    invoke-virtual {v2}, Landroid/hardware/input/PhysicalKeyLayout;->getEnterKey()Landroid/hardware/input/PhysicalKeyLayout$EnterKey;

    move-result-object v2

    .line 94
    .local v2, "enterKey":Landroid/hardware/input/PhysicalKeyLayout$EnterKey;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 95
    .local v3, "width":I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    .line 96
    .local v4, "height":I
    iget-object v5, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    invoke-static {v5}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetKeyboardPadding(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)I

    move-result v5

    .line 97
    .local v5, "keyboardPadding":I
    iget-object v6, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    invoke-static {v6}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetKeyPadding(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)I

    move-result v6

    .line 98
    .local v6, "keyPadding":I
    iget-object v7, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    invoke-static {v7}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetKeyRadius(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)F

    move-result v7

    .line 99
    .local v7, "keyRadius":F
    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyboardBackground:Landroid/graphics/RectF;

    int-to-float v9, v3

    int-to-float v10, v4

    const/4 v11, 0x0

    invoke-virtual {v8, v11, v11, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 100
    mul-int/lit8 v8, v5, 0x2

    sub-int/2addr v3, v8

    .line 101
    mul-int/lit8 v8, v5, 0x2

    sub-int/2addr v4, v8

    .line 102
    if-lez v3, :cond_26d

    if-gtz v4, :cond_4f

    move-object/from16 v17, v1

    move/from16 v29, v3

    move/from16 v33, v4

    move/from16 v24, v5

    goto/16 :goto_275

    .line 107
    :cond_4f
    array-length v15, v1

    .line 108
    .local v15, "rowCount":I
    mul-int/lit8 v8, v15, 0x2

    mul-int/2addr v8, v6

    sub-int v8, v4, v8

    int-to-float v8, v8

    int-to-float v9, v15

    div-float v14, v8, v9

    .line 110
    .local v14, "keyHeight":F
    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    invoke-static {v8, v14}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mcalculateBestTextSizeForKey(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;F)V

    .line 111
    const/4 v8, 0x0

    .line 112
    .local v8, "isoEnterKeyLeft":F
    const/4 v9, 0x0

    .line 113
    .local v9, "isoEnterKeyTop":F
    const/4 v10, 0x0

    .line 114
    .local v10, "isoEnterWidthUnit":F
    const/4 v11, 0x0

    move v13, v11

    .local v13, "i":I
    :goto_63
    if-ge v13, v15, :cond_21e

    .line 115
    aget-object v12, v1, v13

    .line 116
    .local v12, "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    const/4 v11, 0x0

    .line 117
    .local v11, "totalRowWeight":F
    move/from16 v16, v9

    .end local v9    # "isoEnterKeyTop":F
    .local v16, "isoEnterKeyTop":F
    array-length v9, v12

    .line 118
    .local v9, "keysInRow":I
    move-object/from16 v17, v1

    .end local v1    # "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .local v17, "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    array-length v1, v12

    const/16 v18, 0x0

    move/from16 v37, v18

    move/from16 v18, v11

    move/from16 v11, v37

    .end local v11    # "totalRowWeight":F
    .local v18, "totalRowWeight":F
    :goto_76
    if-ge v11, v1, :cond_83

    aget-object v19, v12, v11

    .line 119
    .local v19, "layoutKey":Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    invoke-virtual/range {v19 .. v19}, Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;->keyWeight()F

    move-result v20

    add-float v18, v18, v20

    .line 118
    .end local v19    # "layoutKey":Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    add-int/lit8 v11, v11, 0x1

    goto :goto_76

    .line 121
    :cond_83
    mul-int/lit8 v1, v9, 0x2

    mul-int/2addr v1, v6

    sub-int v1, v3, v1

    int-to-float v1, v1

    div-float v1, v1, v18

    .line 122
    .local v1, "keyWidthInPx":F
    const/4 v11, 0x0

    .line 123
    .local v11, "rowWeightOnLeft":F
    mul-int/lit8 v19, v13, 0x2

    add-int/lit8 v19, v19, 0x1

    mul-int v19, v19, v6

    move/from16 v20, v11

    .end local v11    # "rowWeightOnLeft":F
    .local v20, "rowWeightOnLeft":F
    add-int v11, v5, v19

    int-to-float v11, v11

    move/from16 v19, v15

    .end local v15    # "rowCount":I
    .local v19, "rowCount":I
    int-to-float v15, v13

    mul-float/2addr v15, v14

    add-float/2addr v15, v11

    .line 124
    .local v15, "top":F
    const/4 v11, 0x0

    move/from16 v22, v10

    move/from16 v21, v16

    move/from16 v37, v20

    move/from16 v20, v8

    move/from16 v8, v37

    .end local v10    # "isoEnterWidthUnit":F
    .end local v16    # "isoEnterKeyTop":F
    .local v8, "rowWeightOnLeft":F
    .local v11, "j":I
    .local v20, "isoEnterKeyLeft":F
    .local v21, "isoEnterKeyTop":F
    .local v22, "isoEnterWidthUnit":F
    :goto_a7
    if-ge v11, v9, :cond_1fd

    .line 125
    mul-int/lit8 v10, v11, 0x2

    add-int/lit8 v10, v10, 0x1

    mul-int/2addr v10, v6

    add-int/2addr v10, v5

    int-to-float v10, v10

    mul-float v16, v8, v1

    add-float v10, v10, v16

    .line 127
    .local v10, "left":F
    aget-object v16, v12, v11

    invoke-virtual/range {v16 .. v16}, Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;->keyWeight()F

    move-result v16

    add-float v23, v8, v16

    .line 128
    .end local v8    # "rowWeightOnLeft":F
    .local v23, "rowWeightOnLeft":F
    new-instance v8, Landroid/graphics/RectF;

    aget-object v16, v12, v11

    invoke-virtual/range {v16 .. v16}, Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;->keyWeight()F

    move-result v16

    mul-float v16, v16, v1

    move/from16 v24, v5

    .end local v5    # "keyboardPadding":I
    .local v24, "keyboardPadding":I
    add-float v5, v10, v16

    move/from16 v25, v9

    .end local v9    # "keysInRow":I
    .local v25, "keysInRow":I
    add-float v9, v15, v14

    invoke-direct {v8, v10, v15, v5, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v5, v8

    .line 130
    .local v5, "keyRect":Landroid/graphics/RectF;
    if-eqz v2, :cond_116

    aget-object v8, v12, v11

    invoke-virtual {v8}, Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;->keyCode()I

    move-result v8

    const/16 v9, 0x42

    if-ne v8, v9, :cond_116

    .line 131
    invoke-virtual {v2}, Landroid/hardware/input/PhysicalKeyLayout$EnterKey;->row()I

    move-result v8

    if-ne v8, v13, :cond_105

    invoke-virtual {v2}, Landroid/hardware/input/PhysicalKeyLayout$EnterKey;->column()I

    move-result v8

    if-ne v8, v11, :cond_105

    .line 132
    iget v8, v5, Landroid/graphics/RectF;->left:F

    .line 133
    .end local v20    # "isoEnterKeyLeft":F
    .local v8, "isoEnterKeyLeft":F
    iget v9, v5, Landroid/graphics/RectF;->top:F

    .line 134
    .end local v21    # "isoEnterKeyTop":F
    .local v9, "isoEnterKeyTop":F
    move/from16 v22, v1

    move/from16 v26, v1

    move/from16 v29, v3

    move/from16 v33, v4

    move/from16 v20, v8

    move/from16 v21, v9

    move/from16 v34, v11

    move-object/from16 v35, v12

    move v1, v13

    move/from16 v36, v14

    move/from16 v27, v15

    goto/16 :goto_1e6

    .line 131
    .end local v8    # "isoEnterKeyLeft":F
    .end local v9    # "isoEnterKeyTop":F
    .restart local v20    # "isoEnterKeyLeft":F
    .restart local v21    # "isoEnterKeyTop":F
    :cond_105
    move/from16 v26, v1

    move/from16 v29, v3

    move/from16 v33, v4

    move/from16 v34, v11

    move-object/from16 v35, v12

    move v1, v13

    move/from16 v36, v14

    move/from16 v27, v15

    goto/16 :goto_1e6

    .line 138
    :cond_116
    aget-object v8, v12, v11

    invoke-static {v8}, Landroid/hardware/input/PhysicalKeyLayout;->isSpecialKey(Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;)Z

    move-result v8

    if-eqz v8, :cond_16b

    .line 139
    iget-object v9, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyDrawables:Ljava/util/List;

    new-instance v8, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$TypingKey;

    move/from16 v26, v1

    .end local v1    # "keyWidthInPx":F
    .local v26, "keyWidthInPx":F
    iget-object v1, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 140
    invoke-static {v1}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetTextPadding(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)F

    move-result v1

    move-object/from16 v16, v8

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 141
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetSpecialKeyPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v27

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 142
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetSpecialKeyPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v28

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 143
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetSpecialKeyPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v29

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v32, v16

    move-object/from16 v8, v32

    move/from16 v33, v4

    move-object v4, v9

    .end local v4    # "height":I
    .local v33, "height":I
    move-object/from16 v9, v31

    move/from16 v31, v10

    .end local v10    # "left":F
    .local v31, "left":F
    move-object v10, v5

    move/from16 v34, v11

    .end local v11    # "j":I
    .local v34, "j":I
    move v11, v7

    move-object/from16 v35, v12

    .end local v12    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .local v35, "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    move v12, v1

    move v1, v13

    .end local v13    # "i":I
    .local v1, "i":I
    move-object/from16 v13, v27

    move/from16 v36, v14

    .end local v14    # "keyHeight":F
    .local v36, "keyHeight":F
    move-object/from16 v14, v28

    move/from16 v27, v15

    .end local v15    # "top":F
    .local v27, "top":F
    move-object/from16 v15, v29

    move-object/from16 v16, v30

    invoke-direct/range {v8 .. v16}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$TypingKey;-><init>(Landroid/hardware/input/PhysicalKeyLayout$KeyGlyph;Landroid/graphics/RectF;FFLandroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/hardware/input/KeyboardLayoutPreviewDrawable$TypingKey-IA;)V

    .line 139
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v29, v3

    goto/16 :goto_1e6

    .line 144
    .end local v26    # "keyWidthInPx":F
    .end local v27    # "top":F
    .end local v31    # "left":F
    .end local v33    # "height":I
    .end local v34    # "j":I
    .end local v35    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v36    # "keyHeight":F
    .local v1, "keyWidthInPx":F
    .restart local v4    # "height":I
    .restart local v10    # "left":F
    .restart local v11    # "j":I
    .restart local v12    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .restart local v13    # "i":I
    .restart local v14    # "keyHeight":F
    .restart local v15    # "top":F
    :cond_16b
    move/from16 v26, v1

    move/from16 v33, v4

    move/from16 v31, v10

    move/from16 v34, v11

    move-object/from16 v35, v12

    move v1, v13

    move/from16 v36, v14

    move/from16 v27, v15

    .end local v4    # "height":I
    .end local v10    # "left":F
    .end local v11    # "j":I
    .end local v12    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v13    # "i":I
    .end local v14    # "keyHeight":F
    .end local v15    # "top":F
    .local v1, "i":I
    .restart local v26    # "keyWidthInPx":F
    .restart local v27    # "top":F
    .restart local v31    # "left":F
    .restart local v33    # "height":I
    .restart local v34    # "j":I
    .restart local v35    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .restart local v36    # "keyHeight":F
    aget-object v4, v35, v34

    invoke-static {v4}, Landroid/hardware/input/PhysicalKeyLayout;->isKeyPositionUnsure(Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;)Z

    move-result v4

    if-eqz v4, :cond_1b7

    .line 145
    iget-object v4, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyDrawables:Ljava/util/List;

    new-instance v15, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$UnsureTypingKey;

    aget-object v8, v35, v34

    invoke-virtual {v8}, Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;->glyph()Landroid/hardware/input/PhysicalKeyLayout$KeyGlyph;

    move-result-object v9

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 146
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetTextPadding(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)F

    move-result v12

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 147
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetTypingKeyPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v13

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 148
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetPrimaryGlyphPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v14

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 149
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetSecondaryGlyphPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v16

    const/16 v28, 0x0

    move-object v8, v15

    move-object v10, v5

    move v11, v7

    move/from16 v29, v3

    move-object v3, v15

    .end local v3    # "width":I
    .local v29, "width":I
    move-object/from16 v15, v16

    move-object/from16 v16, v28

    invoke-direct/range {v8 .. v16}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$UnsureTypingKey;-><init>(Landroid/hardware/input/PhysicalKeyLayout$KeyGlyph;Landroid/graphics/RectF;FFLandroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/hardware/input/KeyboardLayoutPreviewDrawable$UnsureTypingKey-IA;)V

    .line 145
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e6

    .line 151
    .end local v29    # "width":I
    .restart local v3    # "width":I
    :cond_1b7
    move/from16 v29, v3

    .end local v3    # "width":I
    .restart local v29    # "width":I
    iget-object v3, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyDrawables:Ljava/util/List;

    new-instance v4, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$TypingKey;

    aget-object v8, v35, v34

    invoke-virtual {v8}, Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;->glyph()Landroid/hardware/input/PhysicalKeyLayout$KeyGlyph;

    move-result-object v9

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 152
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetTextPadding(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)F

    move-result v12

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 153
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetTypingKeyPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v13

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 154
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetPrimaryGlyphPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v14

    iget-object v8, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 155
    invoke-static {v8}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetSecondaryGlyphPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v15

    const/16 v16, 0x0

    move-object v8, v4

    move-object v10, v5

    move v11, v7

    invoke-direct/range {v8 .. v16}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$TypingKey;-><init>(Landroid/hardware/input/PhysicalKeyLayout$KeyGlyph;Landroid/graphics/RectF;FFLandroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/hardware/input/KeyboardLayoutPreviewDrawable$TypingKey-IA;)V

    .line 151
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    .end local v5    # "keyRect":Landroid/graphics/RectF;
    .end local v31    # "left":F
    :goto_1e6
    add-int/lit8 v11, v34, 0x1

    move v13, v1

    move/from16 v8, v23

    move/from16 v5, v24

    move/from16 v9, v25

    move/from16 v1, v26

    move/from16 v15, v27

    move/from16 v3, v29

    move/from16 v4, v33

    move-object/from16 v12, v35

    move/from16 v14, v36

    .end local v34    # "j":I
    .restart local v11    # "j":I
    goto/16 :goto_a7

    .end local v23    # "rowWeightOnLeft":F
    .end local v24    # "keyboardPadding":I
    .end local v25    # "keysInRow":I
    .end local v26    # "keyWidthInPx":F
    .end local v27    # "top":F
    .end local v29    # "width":I
    .end local v33    # "height":I
    .end local v35    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v36    # "keyHeight":F
    .local v1, "keyWidthInPx":F
    .restart local v3    # "width":I
    .restart local v4    # "height":I
    .local v5, "keyboardPadding":I
    .local v8, "rowWeightOnLeft":F
    .local v9, "keysInRow":I
    .restart local v12    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .restart local v13    # "i":I
    .restart local v14    # "keyHeight":F
    .restart local v15    # "top":F
    :cond_1fd
    move/from16 v26, v1

    move/from16 v29, v3

    move/from16 v33, v4

    move/from16 v24, v5

    move/from16 v25, v9

    move/from16 v34, v11

    move-object/from16 v35, v12

    move v1, v13

    move/from16 v36, v14

    move/from16 v27, v15

    .line 114
    .end local v3    # "width":I
    .end local v4    # "height":I
    .end local v5    # "keyboardPadding":I
    .end local v8    # "rowWeightOnLeft":F
    .end local v9    # "keysInRow":I
    .end local v11    # "j":I
    .end local v12    # "row":[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v13    # "i":I
    .end local v14    # "keyHeight":F
    .end local v15    # "top":F
    .end local v18    # "totalRowWeight":F
    .local v1, "i":I
    .restart local v24    # "keyboardPadding":I
    .restart local v29    # "width":I
    .restart local v33    # "height":I
    .restart local v36    # "keyHeight":F
    add-int/lit8 v13, v1, 0x1

    move-object/from16 v1, v17

    move/from16 v15, v19

    move/from16 v8, v20

    move/from16 v9, v21

    move/from16 v10, v22

    .end local v1    # "i":I
    .restart local v13    # "i":I
    goto/16 :goto_63

    .end local v17    # "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v19    # "rowCount":I
    .end local v20    # "isoEnterKeyLeft":F
    .end local v21    # "isoEnterKeyTop":F
    .end local v22    # "isoEnterWidthUnit":F
    .end local v24    # "keyboardPadding":I
    .end local v29    # "width":I
    .end local v33    # "height":I
    .end local v36    # "keyHeight":F
    .local v1, "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .restart local v3    # "width":I
    .restart local v4    # "height":I
    .restart local v5    # "keyboardPadding":I
    .local v8, "isoEnterKeyLeft":F
    .local v9, "isoEnterKeyTop":F
    .local v10, "isoEnterWidthUnit":F
    .restart local v14    # "keyHeight":F
    .local v15, "rowCount":I
    :cond_21e
    move-object/from16 v17, v1

    move/from16 v29, v3

    move/from16 v33, v4

    move/from16 v24, v5

    move/from16 v16, v9

    move v1, v13

    move/from16 v36, v14

    move/from16 v19, v15

    .line 159
    .end local v1    # "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v3    # "width":I
    .end local v4    # "height":I
    .end local v5    # "keyboardPadding":I
    .end local v9    # "isoEnterKeyTop":F
    .end local v13    # "i":I
    .end local v14    # "keyHeight":F
    .end local v15    # "rowCount":I
    .restart local v16    # "isoEnterKeyTop":F
    .restart local v17    # "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .restart local v19    # "rowCount":I
    .restart local v24    # "keyboardPadding":I
    .restart local v29    # "width":I
    .restart local v33    # "height":I
    .restart local v36    # "keyHeight":F
    if-eqz v2, :cond_268

    .line 160
    new-instance v1, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;

    iget-object v3, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mResourceProvider:Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;

    .line 161
    invoke-static {v3}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;->-$$Nest$mgetSpecialKeyPaint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$ResourceProvider;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v1, v7, v3, v4}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;-><init>(FLandroid/graphics/Paint;Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder-IA;)V

    .line 162
    .local v1, "isoEnterKeyBuilder":Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;
    invoke-virtual {v2}, Landroid/hardware/input/PhysicalKeyLayout$EnterKey;->topKeyWeight()F

    move-result v3

    mul-float/2addr v3, v10

    invoke-static {v1, v3}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;->-$$Nest$msetTopWidth(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;F)Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;

    move-result-object v3

    .line 163
    move/from16 v9, v16

    .end local v16    # "isoEnterKeyTop":F
    .restart local v9    # "isoEnterKeyTop":F
    invoke-static {v3, v8, v9}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;->-$$Nest$msetStartPoint(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;FF)Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;

    move-result-object v3

    int-to-float v4, v6

    move/from16 v5, v36

    .end local v36    # "keyHeight":F
    .local v5, "keyHeight":F
    add-float v14, v5, v4

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v14, v4

    .line 164
    invoke-static {v3, v5, v14}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;->-$$Nest$msetVerticalEdges(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;FF)Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;

    move-result-object v3

    .line 165
    invoke-virtual {v2}, Landroid/hardware/input/PhysicalKeyLayout$EnterKey;->bottomKeyWeight()F

    move-result v4

    mul-float/2addr v4, v10

    invoke-static {v3, v4}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;->-$$Nest$msetBottomWidth(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;F)Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;

    .line 166
    iget-object v3, v0, Landroid/hardware/input/KeyboardLayoutPreviewDrawable;->mKeyDrawables:Ljava/util/List;

    invoke-static {v1}, Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;->-$$Nest$mbuild(Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;)Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26c

    .line 159
    .end local v1    # "isoEnterKeyBuilder":Landroid/hardware/input/KeyboardLayoutPreviewDrawable$IsoEnterKey$Builder;
    .end local v5    # "keyHeight":F
    .end local v9    # "isoEnterKeyTop":F
    .restart local v16    # "isoEnterKeyTop":F
    .restart local v36    # "keyHeight":F
    :cond_268
    move/from16 v9, v16

    move/from16 v5, v36

    .line 168
    .end local v16    # "isoEnterKeyTop":F
    .end local v36    # "keyHeight":F
    .restart local v5    # "keyHeight":F
    .restart local v9    # "isoEnterKeyTop":F
    :goto_26c
    return-void

    .line 102
    .end local v8    # "isoEnterKeyLeft":F
    .end local v9    # "isoEnterKeyTop":F
    .end local v10    # "isoEnterWidthUnit":F
    .end local v17    # "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v19    # "rowCount":I
    .end local v24    # "keyboardPadding":I
    .end local v29    # "width":I
    .end local v33    # "height":I
    .local v1, "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .restart local v3    # "width":I
    .restart local v4    # "height":I
    .local v5, "keyboardPadding":I
    :cond_26d
    move-object/from16 v17, v1

    move/from16 v29, v3

    move/from16 v33, v4

    move/from16 v24, v5

    .line 103
    .end local v1    # "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .end local v3    # "width":I
    .end local v4    # "height":I
    .end local v5    # "keyboardPadding":I
    .restart local v17    # "keys":[[Landroid/hardware/input/PhysicalKeyLayout$LayoutKey;
    .restart local v24    # "keyboardPadding":I
    .restart local v29    # "width":I
    .restart local v33    # "height":I
    :goto_275
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid width and height to draw layout preview, width = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, v29

    .end local v29    # "width":I
    .restart local v3    # "width":I
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", height = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v4, v33

    .end local v33    # "height":I
    .restart local v4    # "height":I
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "KeyboardLayoutPreview"

    invoke-static {v5, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return-void
.end method

.method public whitelist setAlpha(I)V
    .registers 2
    .param p1, "alpha"    # I

    .line 183
    return-void
.end method

.method public whitelist setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2
    .param p1, "colorFilter"    # Landroid/graphics/ColorFilter;

    .line 188
    return-void
.end method
