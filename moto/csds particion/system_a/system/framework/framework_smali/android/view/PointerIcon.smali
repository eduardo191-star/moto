.class public final Landroid/view/PointerIcon;
.super Ljava/lang/Object;
.source "PointerIcon.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/PointerIcon$PointerIconVectorStyleFill;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/view/PointerIcon;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist DEFAULT_POINTER_SCALE:F = 1.0f

.field public static final blacklist LARGE_POINTER_SCALE:F = 2.5f

.field public static final blacklist POINTER_ICON_VECTOR_STYLE_FILL_BEGIN:I = 0x0

.field public static final blacklist POINTER_ICON_VECTOR_STYLE_FILL_BLACK:I = 0x0

.field public static final blacklist POINTER_ICON_VECTOR_STYLE_FILL_BLUE:I = 0x4

.field public static final blacklist POINTER_ICON_VECTOR_STYLE_FILL_END:I = 0x4

.field public static final blacklist POINTER_ICON_VECTOR_STYLE_FILL_GREEN:I = 0x1

.field public static final blacklist POINTER_ICON_VECTOR_STYLE_FILL_PINK:I = 0x3

.field public static final blacklist POINTER_ICON_VECTOR_STYLE_FILL_YELLOW:I = 0x2

.field private static final blacklist SYSTEM_ICONS:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/PointerIcon;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o TAG:Ljava/lang/String; = "PointerIcon"

.field public static final whitelist TYPE_ALIAS:I = 0x3f2

.field public static final whitelist TYPE_ALL_SCROLL:I = 0x3f5

.field public static final whitelist TYPE_ARROW:I = 0x3e8

.field public static final whitelist TYPE_CELL:I = 0x3ee

.field public static final whitelist TYPE_CONTEXT_MENU:I = 0x3e9

.field public static final whitelist TYPE_COPY:I = 0x3f3

.field public static final whitelist TYPE_CROSSHAIR:I = 0x3ef

.field public static final greylist-max-o TYPE_CUSTOM:I = -0x1

.field public static final whitelist TYPE_DEFAULT:I = 0x3e8

.field public static final whitelist TYPE_GRAB:I = 0x3fc

.field public static final whitelist TYPE_GRABBING:I = 0x3fd

.field public static final whitelist TYPE_HAND:I = 0x3ea

.field public static final whitelist TYPE_HANDWRITING:I = 0x3fe

.field public static final whitelist TYPE_HELP:I = 0x3eb

.field public static final whitelist TYPE_HORIZONTAL_DOUBLE_ARROW:I = 0x3f6

.field public static final greylist-max-o TYPE_NOT_SPECIFIED:I = 0x1

.field public static final whitelist TYPE_NO_DROP:I = 0x3f4

.field public static final whitelist TYPE_NULL:I = 0x0

.field private static final greylist-max-o TYPE_OEM_FIRST:I = 0x2710

.field public static final greylist-max-o TYPE_SPOT_ANCHOR:I = 0x7d2

.field public static final greylist-max-o TYPE_SPOT_HOVER:I = 0x7d0

.field public static final greylist-max-o TYPE_SPOT_TOUCH:I = 0x7d1

.field public static final whitelist TYPE_TEXT:I = 0x3f0

.field public static final whitelist TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW:I = 0x3f9

.field public static final whitelist TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW:I = 0x3f8

.field public static final whitelist TYPE_VERTICAL_DOUBLE_ARROW:I = 0x3f7

.field public static final whitelist TYPE_VERTICAL_TEXT:I = 0x3f1

.field public static final whitelist TYPE_WAIT:I = 0x3ec

.field public static final whitelist TYPE_ZOOM_IN:I = 0x3fa

.field public static final whitelist TYPE_ZOOM_OUT:I = 0x3fb


# instance fields
.field private greylist-max-r mBitmap:Landroid/graphics/Bitmap;

.field private greylist-max-r mBitmapFrames:[Landroid/graphics/Bitmap;

.field private blacklist mDrawNativeDropShadow:Z

.field private greylist-max-r mDurationPerFrame:I

.field private greylist-max-r mHotSpotX:F

.field private greylist-max-r mHotSpotY:F

.field private final greylist-max-p mType:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmDrawNativeDropShadow(Landroid/view/PointerIcon;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/view/PointerIcon;->mDrawNativeDropShadow:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smgetSystemIcon(I)Landroid/view/PointerIcon;
    .registers 1

    invoke-static {p0}, Landroid/view/PointerIcon;->getSystemIcon(I)Landroid/view/PointerIcon;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 61
    nop

    .line 171
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/view/PointerIcon;->SYSTEM_ICONS:Landroid/util/SparseArray;

    .line 373
    new-instance v0, Landroid/view/PointerIcon$1;

    invoke-direct {v0}, Landroid/view/PointerIcon$1;-><init>()V

    sput-object v0, Landroid/view/PointerIcon;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor greylist-max-o <init>(I)V
    .registers 2
    .param p1, "type"    # I

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    iput p1, p0, Landroid/view/PointerIcon;->mType:I

    .line 218
    return-void
.end method

.method public static whitelist create(Landroid/graphics/Bitmap;FF)Landroid/view/PointerIcon;
    .registers 5
    .param p0, "bitmap"    # Landroid/graphics/Bitmap;
    .param p1, "hotSpotX"    # F
    .param p2, "hotSpotY"    # F

    .line 325
    if-eqz p0, :cond_13

    .line 328
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Landroid/view/PointerIcon;->validateHotSpot(Landroid/graphics/Bitmap;FFZ)V

    .line 330
    new-instance v0, Landroid/view/PointerIcon;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/view/PointerIcon;-><init>(I)V

    .line 331
    .local v0, "icon":Landroid/view/PointerIcon;
    iput-object p0, v0, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    .line 332
    iput p1, v0, Landroid/view/PointerIcon;->mHotSpotX:F

    .line 333
    iput p2, v0, Landroid/view/PointerIcon;->mHotSpotY:F

    .line 334
    return-object v0

    .line 326
    .end local v0    # "icon":Landroid/view/PointerIcon;
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bitmap must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist getBitmapDrawableFromVectorDrawable(Landroid/content/res/Resources;Landroid/graphics/drawable/VectorDrawable;F)Landroid/graphics/drawable/BitmapDrawable;
    .registers 9
    .param p1, "resources"    # Landroid/content/res/Resources;
    .param p2, "vectorDrawable"    # Landroid/graphics/drawable/VectorDrawable;
    .param p3, "pointerScale"    # F

    .line 474
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 475
    invoke-virtual {p2}, Landroid/graphics/drawable/VectorDrawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p3

    float-to-int v1, v1

    .line 476
    invoke-virtual {p2}, Landroid/graphics/drawable/VectorDrawable;->getIntrinsicHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p3

    float-to-int v2, v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 474
    const/4 v4, 0x1

    invoke-static {v0, v1, v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/util/DisplayMetrics;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 478
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 479
    .local v1, "canvas":Landroid/graphics/Canvas;
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p2, v4, v4, v2, v3}, Landroid/graphics/drawable/VectorDrawable;->setBounds(IIII)V

    .line 480
    invoke-virtual {p2, v1}, Landroid/graphics/drawable/VectorDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 481
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v2, p1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v2
.end method

.method private greylist-max-o getBitmapFromDrawable(Landroid/graphics/drawable/BitmapDrawable;)Landroid/graphics/Bitmap;
    .registers 11
    .param p1, "bitmapDrawable"    # Landroid/graphics/drawable/BitmapDrawable;

    .line 452
    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 453
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicWidth()I

    move-result v1

    .line 454
    .local v1, "scaledWidth":I
    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getIntrinsicHeight()I

    move-result v2

    .line 455
    .local v2, "scaledHeight":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    if-ne v1, v3, :cond_19

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-ne v2, v3, :cond_19

    .line 456
    return-object v0

    .line 459
    :cond_19
    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {v3, v6, v6, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 460
    .local v3, "src":Landroid/graphics/Rect;
    new-instance v4, Landroid/graphics/RectF;

    int-to-float v5, v1

    int-to-float v6, v2

    const/4 v7, 0x0

    invoke-direct {v4, v7, v7, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 462
    .local v4, "dst":Landroid/graphics/RectF;
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    invoke-static {v1, v2, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 463
    .local v5, "scaled":Landroid/graphics/Bitmap;
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 464
    .local v6, "canvas":Landroid/graphics/Canvas;
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 465
    .local v7, "paint":Landroid/graphics/Paint;
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 466
    invoke-virtual {v6, v0, v3, v4, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 467
    return-object v5
.end method

.method public static blacklist getLoadedSystemIcon(Landroid/content/Context;IZF)Landroid/view/PointerIcon;
    .registers 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "type"    # I
    .param p2, "useLargeIcons"    # Z
    .param p3, "pointerScale"    # F

    .line 260
    const/4 v0, 0x1

    if-eq p1, v0, :cond_7d

    .line 264
    const/4 v0, -0x1

    if-eq p1, v0, :cond_75

    .line 268
    invoke-static {p1}, Landroid/view/PointerIcon;->getSystemIconTypeIndex(I)I

    move-result v1

    .line 269
    .local v1, "typeIndex":I
    const/16 v2, 0x3e8

    if-gez v1, :cond_12

    .line 270
    invoke-static {v2}, Landroid/view/PointerIcon;->getSystemIconTypeIndex(I)I

    move-result v1

    .line 274
    :cond_12
    invoke-static {}, Landroid/view/flags/Flags;->enableVectorCursorA11ySettings()Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 275
    const v3, 0x1030462

    .local v3, "defStyle":I
    goto :goto_2f

    .line 279
    .end local v3    # "defStyle":I
    :cond_1c
    if-eqz p2, :cond_22

    .line 280
    const v3, 0x1030338

    .restart local v3    # "defStyle":I
    goto :goto_2f

    .line 281
    .end local v3    # "defStyle":I
    :cond_22
    invoke-static {}, Landroid/view/flags/Flags;->enableVectorCursors()Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 282
    const v3, 0x1030462

    .restart local v3    # "defStyle":I
    goto :goto_2f

    .line 284
    .end local v3    # "defStyle":I
    :cond_2c
    const v3, 0x103033f

    .line 287
    .restart local v3    # "defStyle":I
    :goto_2f
    const/4 v4, 0x0

    sget-object v5, Lcom/android/internal/R$styleable;->Pointer:[I

    const/4 v6, 0x0

    invoke-virtual {p0, v4, v5, v6, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 290
    .local v4, "a":Landroid/content/res/TypedArray;
    invoke-virtual {v4, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    .line 291
    .local v5, "resourceId":I
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 293
    if-ne v5, v0, :cond_64

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Missing theme resources for pointer icon type "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "PointerIcon"

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    if-ne p1, v2, :cond_5f

    .line 296
    invoke-static {v6}, Landroid/view/PointerIcon;->getSystemIcon(I)Landroid/view/PointerIcon;

    move-result-object v0

    goto :goto_63

    .line 297
    :cond_5f
    invoke-static {p0, v2, p2, p3}, Landroid/view/PointerIcon;->getLoadedSystemIcon(Landroid/content/Context;IZF)Landroid/view/PointerIcon;

    move-result-object v0

    .line 295
    :goto_63
    return-object v0

    .line 300
    :cond_64
    new-instance v0, Landroid/view/PointerIcon;

    invoke-direct {v0, p1}, Landroid/view/PointerIcon;-><init>(I)V

    .line 301
    .local v0, "icon":Landroid/view/PointerIcon;
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    invoke-direct {v0, v2, v5, v6, p3}, Landroid/view/PointerIcon;->loadResource(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;F)V

    .line 302
    return-object v0

    .line 265
    .end local v0    # "icon":Landroid/view/PointerIcon;
    .end local v1    # "typeIndex":I
    .end local v3    # "defStyle":I
    .end local v4    # "a":Landroid/content/res/TypedArray;
    .end local v5    # "resourceId":I
    :cond_75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Custom icons must be loaded when they\'re created"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 261
    :cond_7d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot load icon for type TYPE_NOT_SPECIFIED"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist getSystemIcon(I)Landroid/view/PointerIcon;
    .registers 3
    .param p0, "type"    # I

    .line 242
    const/4 v0, -0x1

    if-eq p0, v0, :cond_19

    .line 245
    sget-object v0, Landroid/view/PointerIcon;->SYSTEM_ICONS:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/PointerIcon;

    .line 246
    .local v0, "icon":Landroid/view/PointerIcon;
    if-nez v0, :cond_18

    .line 247
    new-instance v1, Landroid/view/PointerIcon;

    invoke-direct {v1, p0}, Landroid/view/PointerIcon;-><init>(I)V

    move-object v0, v1

    .line 248
    sget-object v1, Landroid/view/PointerIcon;->SYSTEM_ICONS:Landroid/util/SparseArray;

    invoke-virtual {v1, p0, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 250
    :cond_18
    return-object v0

    .line 243
    .end local v0    # "icon":Landroid/view/PointerIcon;
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "cannot get system icon for TYPE_CUSTOM"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "type"    # I

    .line 230
    if-eqz p0, :cond_7

    .line 238
    invoke-static {p1}, Landroid/view/PointerIcon;->getSystemIcon(I)Landroid/view/PointerIcon;

    move-result-object v0

    return-object v0

    .line 236
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "context must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static greylist-max-o getSystemIconTypeIndex(I)I
    .registers 2
    .param p0, "type"    # I

    .line 597
    sparse-switch p0, :sswitch_data_48

    .line 651
    const/4 v0, -0x1

    return v0

    .line 605
    :sswitch_5
    const/16 v0, 0xe

    return v0

    .line 603
    :sswitch_8
    const/16 v0, 0x10

    return v0

    .line 601
    :sswitch_b
    const/16 v0, 0xf

    return v0

    .line 649
    :sswitch_e
    const/16 v0, 0xa

    return v0

    .line 647
    :sswitch_11
    const/16 v0, 0x8

    return v0

    .line 645
    :sswitch_14
    const/4 v0, 0x7

    return v0

    .line 643
    :sswitch_16
    const/16 v0, 0x18

    return v0

    .line 641
    :sswitch_19
    const/16 v0, 0x17

    return v0

    .line 638
    :sswitch_1c
    const/16 v0, 0x12

    return v0

    .line 635
    :sswitch_1f
    const/16 v0, 0x13

    return v0

    .line 633
    :sswitch_22
    const/16 v0, 0x14

    return v0

    .line 631
    :sswitch_25
    const/16 v0, 0xc

    return v0

    .line 627
    :sswitch_28
    const/4 v0, 0x1

    return v0

    .line 629
    :sswitch_2a
    const/16 v0, 0xd

    return v0

    .line 625
    :sswitch_2d
    const/4 v0, 0x5

    return v0

    .line 623
    :sswitch_2f
    const/4 v0, 0x0

    return v0

    .line 621
    :sswitch_31
    const/16 v0, 0x15

    return v0

    .line 619
    :sswitch_34
    const/16 v0, 0x11

    return v0

    .line 617
    :sswitch_37
    const/4 v0, 0x6

    return v0

    .line 615
    :sswitch_39
    const/4 v0, 0x3

    return v0

    .line 613
    :sswitch_3b
    const/16 v0, 0x16

    return v0

    .line 611
    :sswitch_3e
    const/16 v0, 0xb

    return v0

    .line 607
    :sswitch_41
    const/16 v0, 0x9

    return v0

    .line 609
    :sswitch_44
    const/4 v0, 0x4

    return v0

    .line 599
    :sswitch_46
    const/4 v0, 0x2

    return v0

    :sswitch_data_48
    .sparse-switch
        0x3e8 -> :sswitch_46
        0x3e9 -> :sswitch_44
        0x3ea -> :sswitch_41
        0x3eb -> :sswitch_3e
        0x3ec -> :sswitch_3b
        0x3ee -> :sswitch_39
        0x3ef -> :sswitch_37
        0x3f0 -> :sswitch_34
        0x3f1 -> :sswitch_31
        0x3f2 -> :sswitch_2f
        0x3f3 -> :sswitch_2d
        0x3f4 -> :sswitch_2a
        0x3f5 -> :sswitch_28
        0x3f6 -> :sswitch_25
        0x3f7 -> :sswitch_22
        0x3f8 -> :sswitch_1f
        0x3f9 -> :sswitch_1c
        0x3fa -> :sswitch_19
        0x3fb -> :sswitch_16
        0x3fc -> :sswitch_14
        0x3fd -> :sswitch_11
        0x3fe -> :sswitch_e
        0x7d0 -> :sswitch_b
        0x7d1 -> :sswitch_8
        0x7d2 -> :sswitch_5
    .end sparse-switch
.end method

.method private blacklist isLoaded()Z
    .registers 4

    .line 306
    iget-object v0, p0, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2d

    iget v0, p0, Landroid/view/PointerIcon;->mHotSpotX:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_2d

    iget v0, p0, Landroid/view/PointerIcon;->mHotSpotX:F

    iget-object v2, p0, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2d

    iget v0, p0, Landroid/view/PointerIcon;->mHotSpotY:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_2d

    iget v0, p0, Landroid/view/PointerIcon;->mHotSpotY:F

    iget-object v1, p0, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    .line 307
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_2d

    const/4 v0, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    .line 306
    :goto_2e
    return v0
.end method

.method public static whitelist load(Landroid/content/res/Resources;I)Landroid/view/PointerIcon;
    .registers 5
    .param p0, "resources"    # Landroid/content/res/Resources;
    .param p1, "resourceId"    # I

    .line 359
    if-eqz p0, :cond_f

    .line 363
    new-instance v0, Landroid/view/PointerIcon;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/view/PointerIcon;-><init>(I)V

    .line 364
    .local v0, "icon":Landroid/view/PointerIcon;
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, p0, p1, v1, v2}, Landroid/view/PointerIcon;->loadResource(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;F)V

    .line 365
    return-object v0

    .line 360
    .end local v0    # "icon":Landroid/view/PointerIcon;
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "resources must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist loadResource(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;F)V
    .registers 24
    .param p1, "resources"    # Landroid/content/res/Resources;
    .param p2, "resourceId"    # I
    .param p3, "theme"    # Landroid/content/res/Resources$Theme;
    .param p4, "pointerScale"    # F

    .line 486
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p4

    invoke-virtual/range {p1 .. p2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v4

    .line 491
    .local v4, "parser":Landroid/content/res/XmlResourceParser;
    :try_start_a
    const-string/jumbo v0, "pointer-icon"

    invoke-static {v4, v0}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 493
    sget-object v0, Lcom/android/internal/R$styleable;->PointerIcon:[I

    invoke-virtual {v2, v4, v0}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 495
    .local v0, "a":Landroid/content/res/TypedArray;
    const/4 v5, 0x0

    invoke-virtual {v0, v5, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    .line 496
    .local v6, "bitmapRes":I
    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-virtual {v0, v8, v7}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v9

    mul-float/2addr v9, v3

    .line 498
    .local v9, "hotSpotX":F
    const/4 v10, 0x2

    invoke-virtual {v0, v10, v7}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v7

    mul-float/2addr v7, v3

    .line 500
    .local v7, "hotSpotY":F
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2b} :catch_148
    .catchall {:try_start_a .. :try_end_2b} :catchall_144

    .line 504
    .end local v0    # "a":Landroid/content/res/TypedArray;
    invoke-interface {v4}, Landroid/content/res/XmlResourceParser;->close()V

    .line 505
    nop

    .line 507
    if-eqz v6, :cond_13c

    .line 511
    move-object/from16 v10, p3

    invoke-virtual {v2, v6, v10}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 512
    .local v0, "drawable":Landroid/graphics/drawable/Drawable;
    instance-of v11, v0, Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v11, :cond_10d

    .line 514
    move-object v11, v0

    check-cast v11, Landroid/graphics/drawable/AnimationDrawable;

    .line 515
    .local v11, "animationDrawable":Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual {v11}, Landroid/graphics/drawable/AnimationDrawable;->getNumberOfFrames()I

    move-result v12

    .line 516
    .local v12, "frames":I
    invoke-virtual {v11, v5}, Landroid/graphics/drawable/AnimationDrawable;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 517
    if-ne v12, v8, :cond_55

    .line 518
    const-string v5, "PointerIcon"

    const-string v13, "Animation icon with single frame -- simply treating the first frame as a normal bitmap icon."

    invoke-static {v5, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v16, v0

    move/from16 v17, v6

    goto/16 :goto_10a

    .line 522
    :cond_55
    invoke-virtual {v11, v5}, Landroid/graphics/drawable/AnimationDrawable;->getDuration(I)I

    move-result v5

    iput v5, v1, Landroid/view/PointerIcon;->mDurationPerFrame:I

    .line 523
    add-int/lit8 v5, v12, -0x1

    new-array v5, v5, [Landroid/graphics/Bitmap;

    iput-object v5, v1, Landroid/view/PointerIcon;->mBitmapFrames:[Landroid/graphics/Bitmap;

    .line 524
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    .line 525
    .local v5, "width":I
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v13

    .line 526
    .local v13, "height":I
    instance-of v14, v0, Landroid/graphics/drawable/VectorDrawable;

    .line 527
    .local v14, "isVectorAnimation":Z
    iput-boolean v14, v1, Landroid/view/PointerIcon;->mDrawNativeDropShadow:Z

    .line 528
    const/4 v15, 0x1

    .local v15, "i":I
    :goto_6e
    if-ge v15, v12, :cond_104

    .line 529
    invoke-virtual {v11, v15}, Landroid/graphics/drawable/AnimationDrawable;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    .line 530
    .local v8, "drawableFrame":Landroid/graphics/drawable/Drawable;
    move-object/from16 v16, v0

    .end local v0    # "drawable":Landroid/graphics/drawable/Drawable;
    .local v16, "drawable":Landroid/graphics/drawable/Drawable;
    instance-of v0, v8, Landroid/graphics/drawable/BitmapDrawable;

    if-nez v0, :cond_8b

    instance-of v0, v8, Landroid/graphics/drawable/VectorDrawable;

    if-eqz v0, :cond_81

    move/from16 v17, v6

    goto :goto_8d

    .line 532
    :cond_81
    new-instance v0, Ljava/lang/IllegalArgumentException;

    move/from16 v17, v6

    .end local v6    # "bitmapRes":I
    .local v17, "bitmapRes":I
    const-string v6, "Frame of an animated pointer icon must refer to a bitmap drawable or vector drawable."

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 530
    .end local v17    # "bitmapRes":I
    .restart local v6    # "bitmapRes":I
    :cond_8b
    move/from16 v17, v6

    .line 535
    .end local v6    # "bitmapRes":I
    .restart local v17    # "bitmapRes":I
    :goto_8d
    instance-of v0, v8, Landroid/graphics/drawable/VectorDrawable;

    if-ne v14, v0, :cond_e3

    .line 540
    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    if-ne v0, v5, :cond_c2

    .line 541
    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    if-ne v0, v13, :cond_bf

    .line 546
    if-eqz v14, :cond_a6

    .line 547
    move-object v0, v8

    check-cast v0, Landroid/graphics/drawable/VectorDrawable;

    invoke-direct {v1, v2, v0, v3}, Landroid/view/PointerIcon;->getBitmapDrawableFromVectorDrawable(Landroid/content/res/Resources;Landroid/graphics/drawable/VectorDrawable;F)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v8

    .line 550
    :cond_a6
    iget-object v0, v1, Landroid/view/PointerIcon;->mBitmapFrames:[Landroid/graphics/Bitmap;

    add-int/lit8 v6, v15, -0x1

    move/from16 v18, v5

    .end local v5    # "width":I
    .local v18, "width":I
    move-object v5, v8

    check-cast v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, v5}, Landroid/view/PointerIcon;->getBitmapFromDrawable(Landroid/graphics/drawable/BitmapDrawable;)Landroid/graphics/Bitmap;

    move-result-object v5

    aput-object v5, v0, v6

    .line 528
    .end local v8    # "drawableFrame":Landroid/graphics/drawable/Drawable;
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v16

    move/from16 v6, v17

    move/from16 v5, v18

    const/4 v8, 0x1

    goto :goto_6e

    .line 541
    .end local v18    # "width":I
    .restart local v5    # "width":I
    .restart local v8    # "drawableFrame":Landroid/graphics/drawable/Drawable;
    :cond_bf
    move/from16 v18, v5

    .end local v5    # "width":I
    .restart local v18    # "width":I
    goto :goto_c4

    .line 540
    .end local v18    # "width":I
    .restart local v5    # "width":I
    :cond_c2
    move/from16 v18, v5

    .line 542
    .end local v5    # "width":I
    .restart local v18    # "width":I
    :goto_c4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "The bitmap size of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-th frame is different. All frames should have the exact same size and share the same hotspot."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 536
    .end local v18    # "width":I
    .restart local v5    # "width":I
    :cond_e3
    move/from16 v18, v5

    .end local v5    # "width":I
    .restart local v18    # "width":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "The drawable of the "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-th frame is a different type from the others. All frames should be the same type."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 528
    .end local v8    # "drawableFrame":Landroid/graphics/drawable/Drawable;
    .end local v16    # "drawable":Landroid/graphics/drawable/Drawable;
    .end local v17    # "bitmapRes":I
    .end local v18    # "width":I
    .restart local v0    # "drawable":Landroid/graphics/drawable/Drawable;
    .restart local v5    # "width":I
    .restart local v6    # "bitmapRes":I
    :cond_104
    move-object/from16 v16, v0

    move/from16 v18, v5

    move/from16 v17, v6

    .line 554
    .end local v5    # "width":I
    .end local v11    # "animationDrawable":Landroid/graphics/drawable/AnimationDrawable;
    .end local v12    # "frames":I
    .end local v13    # "height":I
    .end local v14    # "isVectorAnimation":Z
    .end local v15    # "i":I
    :goto_10a
    move-object/from16 v0, v16

    .end local v0    # "drawable":Landroid/graphics/drawable/Drawable;
    .end local v6    # "bitmapRes":I
    .restart local v16    # "drawable":Landroid/graphics/drawable/Drawable;
    .restart local v17    # "bitmapRes":I
    goto :goto_10f

    .line 512
    .end local v16    # "drawable":Landroid/graphics/drawable/Drawable;
    .end local v17    # "bitmapRes":I
    .restart local v0    # "drawable":Landroid/graphics/drawable/Drawable;
    .restart local v6    # "bitmapRes":I
    :cond_10d
    move/from16 v17, v6

    .line 554
    .end local v6    # "bitmapRes":I
    .restart local v17    # "bitmapRes":I
    :goto_10f
    instance-of v5, v0, Landroid/graphics/drawable/VectorDrawable;

    if-eqz v5, :cond_11d

    .line 555
    const/4 v5, 0x1

    iput-boolean v5, v1, Landroid/view/PointerIcon;->mDrawNativeDropShadow:Z

    .line 556
    move-object v5, v0

    check-cast v5, Landroid/graphics/drawable/VectorDrawable;

    invoke-direct {v1, v2, v5, v3}, Landroid/view/PointerIcon;->getBitmapDrawableFromVectorDrawable(Landroid/content/res/Resources;Landroid/graphics/drawable/VectorDrawable;F)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    .line 559
    :cond_11d
    instance-of v5, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v5, :cond_134

    .line 564
    move-object v5, v0

    check-cast v5, Landroid/graphics/drawable/BitmapDrawable;

    .line 565
    .local v5, "bitmapDrawable":Landroid/graphics/drawable/BitmapDrawable;
    invoke-direct {v1, v5}, Landroid/view/PointerIcon;->getBitmapFromDrawable(Landroid/graphics/drawable/BitmapDrawable;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 568
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    const/4 v8, 0x1

    invoke-static {v6, v9, v7, v8}, Landroid/view/PointerIcon;->validateHotSpot(Landroid/graphics/Bitmap;FFZ)V

    .line 570
    iput-object v6, v1, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    .line 571
    iput v9, v1, Landroid/view/PointerIcon;->mHotSpotX:F

    .line 572
    iput v7, v1, Landroid/view/PointerIcon;->mHotSpotY:F

    .line 573
    nop

    .line 574
    return-void

    .line 560
    .end local v5    # "bitmapDrawable":Landroid/graphics/drawable/BitmapDrawable;
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    :cond_134
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "<pointer-icon> bitmap attribute must refer to a bitmap drawable."

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 508
    .end local v0    # "drawable":Landroid/graphics/drawable/Drawable;
    .end local v17    # "bitmapRes":I
    .local v6, "bitmapRes":I
    :cond_13c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v5, "<pointer-icon> is missing bitmap attribute."

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 504
    .end local v6    # "bitmapRes":I
    .end local v7    # "hotSpotY":F
    .end local v9    # "hotSpotX":F
    :catchall_144
    move-exception v0

    move-object/from16 v10, p3

    goto :goto_154

    .line 501
    :catch_148
    move-exception v0

    move-object/from16 v10, p3

    .line 502
    .local v0, "ex":Ljava/lang/Exception;
    :try_start_14b
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "Exception parsing pointer icon resource."

    invoke-direct {v5, v6, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v4    # "parser":Landroid/content/res/XmlResourceParser;
    .end local p0    # "this":Landroid/view/PointerIcon;
    .end local p1    # "resources":Landroid/content/res/Resources;
    .end local p2    # "resourceId":I
    .end local p3    # "theme":Landroid/content/res/Resources$Theme;
    .end local p4    # "pointerScale":F
    throw v5
    :try_end_153
    .catchall {:try_start_14b .. :try_end_153} :catchall_153

    .line 504
    .end local v0    # "ex":Ljava/lang/Exception;
    .restart local v4    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local p0    # "this":Landroid/view/PointerIcon;
    .restart local p1    # "resources":Landroid/content/res/Resources;
    .restart local p2    # "resourceId":I
    .restart local p3    # "theme":Landroid/content/res/Resources$Theme;
    .restart local p4    # "pointerScale":F
    :catchall_153
    move-exception v0

    :goto_154
    invoke-interface {v4}, Landroid/content/res/XmlResourceParser;->close()V

    .line 505
    throw v0
.end method

.method public static blacklist typeToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "type"    # I

    .line 660
    sparse-switch p0, :sswitch_data_5c

    .line 689
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 667
    :sswitch_8
    const-string v0, "SPOT_ANCHOR"

    return-object v0

    .line 666
    :sswitch_b
    const-string v0, "SPOT_TOUCH"

    return-object v0

    .line 665
    :sswitch_e
    const-string v0, "SPOT_HOVER"

    return-object v0

    .line 688
    :sswitch_11
    const-string v0, "HANDWRITING"

    return-object v0

    .line 687
    :sswitch_14
    const-string v0, "GRABBING"

    return-object v0

    .line 686
    :sswitch_17
    const-string v0, "GRAB"

    return-object v0

    .line 685
    :sswitch_1a
    const-string v0, "ZOOM_OUT"

    return-object v0

    .line 684
    :sswitch_1d
    const-string v0, "ZOOM_IN"

    return-object v0

    .line 683
    :sswitch_20
    const-string v0, "TOP_LEFT_DIAGONAL_DOUBLE_ARROW"

    return-object v0

    .line 682
    :sswitch_23
    const-string v0, "TOP_RIGHT_DIAGONAL_DOUBLE_ARROW"

    return-object v0

    .line 681
    :sswitch_26
    const-string v0, "VERTICAL_DOUBLE_ARROW"

    return-object v0

    .line 680
    :sswitch_29
    const-string v0, "HORIZONTAL_DOUBLE_ARROW"

    return-object v0

    .line 679
    :sswitch_2c
    const-string v0, "ALL_SCROLL"

    return-object v0

    .line 678
    :sswitch_2f
    const-string v0, "NO_DROP"

    return-object v0

    .line 677
    :sswitch_32
    const-string v0, "COPY"

    return-object v0

    .line 676
    :sswitch_35
    const-string v0, "ALIAS"

    return-object v0

    .line 675
    :sswitch_38
    const-string v0, "VERTICAL_TEXT"

    return-object v0

    .line 674
    :sswitch_3b
    const-string v0, "TEXT"

    return-object v0

    .line 673
    :sswitch_3e
    const-string v0, "CROSSHAIR"

    return-object v0

    .line 672
    :sswitch_41
    const-string v0, "CELL"

    return-object v0

    .line 671
    :sswitch_44
    const-string v0, "WAIT"

    return-object v0

    .line 670
    :sswitch_47
    const-string v0, "HELP"

    return-object v0

    .line 669
    :sswitch_4a
    const-string v0, "HAND"

    return-object v0

    .line 668
    :sswitch_4d
    const-string v0, "CONTEXT_MENU"

    return-object v0

    .line 664
    :sswitch_50
    const-string v0, "ARROW"

    return-object v0

    .line 663
    :sswitch_53
    const-string v0, "NOT_SPECIFIED"

    return-object v0

    .line 662
    :sswitch_56
    const-string v0, "NULL"

    return-object v0

    .line 661
    :sswitch_59
    const-string v0, "CUSTOM"

    return-object v0

    :sswitch_data_5c
    .sparse-switch
        -0x1 -> :sswitch_59
        0x0 -> :sswitch_56
        0x1 -> :sswitch_53
        0x3e8 -> :sswitch_50
        0x3e9 -> :sswitch_4d
        0x3ea -> :sswitch_4a
        0x3eb -> :sswitch_47
        0x3ec -> :sswitch_44
        0x3ee -> :sswitch_41
        0x3ef -> :sswitch_3e
        0x3f0 -> :sswitch_3b
        0x3f1 -> :sswitch_38
        0x3f2 -> :sswitch_35
        0x3f3 -> :sswitch_32
        0x3f4 -> :sswitch_2f
        0x3f5 -> :sswitch_2c
        0x3f6 -> :sswitch_29
        0x3f7 -> :sswitch_26
        0x3f8 -> :sswitch_23
        0x3f9 -> :sswitch_20
        0x3fa -> :sswitch_1d
        0x3fb -> :sswitch_1a
        0x3fc -> :sswitch_17
        0x3fd -> :sswitch_14
        0x3fe -> :sswitch_11
        0x7d0 -> :sswitch_e
        0x7d1 -> :sswitch_b
        0x7d2 -> :sswitch_8
    .end sparse-switch
.end method

.method private static blacklist validateHotSpot(Landroid/graphics/Bitmap;FFZ)V
    .registers 7
    .param p0, "bitmap"    # Landroid/graphics/Bitmap;
    .param p1, "hotSpotX"    # F
    .param p2, "hotSpotY"    # F
    .param p3, "isScaled"    # Z

    .line 586
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_39

    if-eqz p3, :cond_f

    float-to-int v1, p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_39

    goto :goto_18

    .line 587
    :cond_f
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    cmpl-float v1, p1, v1

    if-gez v1, :cond_39

    .line 590
    :goto_18
    cmpg-float v0, p2, v0

    if-ltz v0, :cond_30

    if-eqz p3, :cond_26

    float-to-int v0, p2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-gt v0, v1, :cond_30

    goto :goto_2f

    .line 591
    :cond_26
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-gez v0, :cond_30

    .line 594
    :goto_2f
    return-void

    .line 592
    :cond_30
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "y hotspot lies outside of the bitmap area"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 588
    :cond_39
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "x hotspot lies outside of the bitmap area"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist vectorFillStyleToResource(I)I
    .registers 2
    .param p0, "fillStyle"    # I

    .line 699
    const v0, 0x1030340

    packed-switch p0, :pswitch_data_1a

    .line 710
    goto :goto_18

    .line 709
    :pswitch_7
    const v0, 0x1030341

    goto :goto_18

    .line 707
    :pswitch_b
    const v0, 0x1030343

    goto :goto_18

    .line 705
    :pswitch_f
    const v0, 0x1030344

    goto :goto_18

    .line 703
    :pswitch_13
    const v0, 0x1030342

    goto :goto_18

    .line 701
    :pswitch_17
    nop

    .line 699
    :goto_18
    return v0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_13
        :pswitch_f
        :pswitch_b
        :pswitch_7
    .end packed-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 398
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "other"    # Ljava/lang/Object;

    .line 421
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 422
    return v0

    .line 425
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2f

    instance-of v2, p1, Landroid/view/PointerIcon;

    if-nez v2, :cond_c

    goto :goto_2f

    .line 429
    :cond_c
    move-object v2, p1

    check-cast v2, Landroid/view/PointerIcon;

    .line 430
    .local v2, "otherIcon":Landroid/view/PointerIcon;
    iget v3, p0, Landroid/view/PointerIcon;->mType:I

    iget v4, v2, Landroid/view/PointerIcon;->mType:I

    if-eq v3, v4, :cond_16

    .line 431
    return v1

    .line 434
    :cond_16
    iget-object v3, p0, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v4, v2, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    if-ne v3, v4, :cond_2e

    iget v3, p0, Landroid/view/PointerIcon;->mHotSpotX:F

    iget v4, v2, Landroid/view/PointerIcon;->mHotSpotX:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_2e

    iget v3, p0, Landroid/view/PointerIcon;->mHotSpotY:F

    iget v4, v2, Landroid/view/PointerIcon;->mHotSpotY:F

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_2d

    goto :goto_2e

    .line 440
    :cond_2d
    return v0

    .line 437
    :cond_2e
    :goto_2e
    return v1

    .line 426
    .end local v2    # "otherIcon":Landroid/view/PointerIcon;
    :cond_2f
    :goto_2f
    return v1
.end method

.method public blacklist getBitmap()Landroid/graphics/Bitmap;
    .registers 2

    .line 732
    iget-object v0, p0, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public greylist-max-o getType()I
    .registers 2

    .line 370
    iget v0, p0, Landroid/view/PointerIcon;->mType:I

    return v0
.end method

.method public blacklist setDrawNativeDropShadow(Z)V
    .registers 2
    .param p1, "drawNativeDropShadow"    # Z

    .line 722
    iput-boolean p1, p0, Landroid/view/PointerIcon;->mDrawNativeDropShadow:Z

    .line 723
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 578
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PointerIcon{type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/view/PointerIcon;->mType:I

    invoke-static {v1}, Landroid/view/PointerIcon;->typeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hotspotX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/view/PointerIcon;->mHotSpotX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hotspotY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/view/PointerIcon;->mHotSpotY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 403
    iget v0, p0, Landroid/view/PointerIcon;->mType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 404
    iget v0, p0, Landroid/view/PointerIcon;->mType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_b

    .line 407
    return-void

    .line 410
    :cond_b
    invoke-direct {p0}, Landroid/view/PointerIcon;->isLoaded()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 413
    iget-object v0, p0, Landroid/view/PointerIcon;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Bitmap;->writeToParcel(Landroid/os/Parcel;I)V

    .line 414
    iget v0, p0, Landroid/view/PointerIcon;->mHotSpotX:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 415
    iget v0, p0, Landroid/view/PointerIcon;->mHotSpotY:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 416
    iget-boolean v0, p0, Landroid/view/PointerIcon;->mDrawNativeDropShadow:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 417
    return-void

    .line 411
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Custom icon should be loaded upon creation"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
