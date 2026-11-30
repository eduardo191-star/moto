.class public Landroid/app/Notification$Colors;
.super Ljava/lang/Object;
.source "Notification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/Notification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Colors"
.end annotation


# instance fields
.field private blacklist mBackgroundColor:I

.field private blacklist mContrastColor:I

.field private blacklist mErrorColor:I

.field private blacklist mOnTertiaryAccentTextColor:I

.field private blacklist mOnTertiaryFixedAccentTextColor:I

.field private blacklist mPaletteIsForColorized:Z

.field private blacklist mPaletteIsForNightMode:Z

.field private blacklist mPaletteIsForRawColor:I

.field private blacklist mPrimaryAccentColor:I

.field private blacklist mPrimaryTextColor:I

.field private blacklist mProtectionColor:I

.field private blacklist mRippleAlpha:I

.field private blacklist mSecondaryAccentColor:I

.field private blacklist mSecondaryTextColor:I

.field private blacklist mTertiaryAccentColor:I

.field private blacklist mTertiaryFixedDimAccentColor:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smflattenAlpha(II)I
    .registers 2

    invoke-static {p0, p1}, Landroid/app/Notification$Colors;->flattenAlpha(II)I

    move-result p0

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 13627
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13628
    const/4 v0, 0x1

    iput v0, p0, Landroid/app/Notification$Colors;->mPaletteIsForRawColor:I

    .line 13629
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/app/Notification$Colors;->mPaletteIsForColorized:Z

    .line 13630
    iput-boolean v1, p0, Landroid/app/Notification$Colors;->mPaletteIsForNightMode:Z

    .line 13632
    iput v0, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    .line 13633
    iput v0, p0, Landroid/app/Notification$Colors;->mProtectionColor:I

    .line 13634
    iput v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    .line 13635
    iput v0, p0, Landroid/app/Notification$Colors;->mSecondaryTextColor:I

    .line 13636
    iput v0, p0, Landroid/app/Notification$Colors;->mPrimaryAccentColor:I

    .line 13637
    iput v0, p0, Landroid/app/Notification$Colors;->mSecondaryAccentColor:I

    .line 13638
    iput v0, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    .line 13639
    iput v0, p0, Landroid/app/Notification$Colors;->mOnTertiaryAccentTextColor:I

    .line 13640
    iput v0, p0, Landroid/app/Notification$Colors;->mTertiaryFixedDimAccentColor:I

    .line 13641
    iput v0, p0, Landroid/app/Notification$Colors;->mOnTertiaryFixedAccentTextColor:I

    .line 13643
    iput v0, p0, Landroid/app/Notification$Colors;->mErrorColor:I

    .line 13644
    iput v0, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    .line 13645
    const/16 v0, 0x33

    iput v0, p0, Landroid/app/Notification$Colors;->mRippleAlpha:I

    return-void
.end method

.method private static blacklist calculateContrastColor(Landroid/content/Context;IIIZ)I
    .registers 7
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "rawColor"    # I
    .param p2, "accentColor"    # I
    .param p3, "backgroundColor"    # I
    .param p4, "nightMode"    # Z

    .line 13795
    if-nez p1, :cond_b

    .line 13796
    move v0, p2

    .line 13797
    .local v0, "color":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 13798
    invoke-static {p0, p3, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolveDefaultColor(Landroid/content/Context;IZ)I

    move-result v0

    goto :goto_f

    .line 13801
    .end local v0    # "color":I
    :cond_b
    invoke-static {p0, p1, p3, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolveContrastColor(Landroid/content/Context;IIZ)I

    move-result v0

    .line 13804
    .restart local v0    # "color":I
    :cond_f
    :goto_f
    invoke-static {v0, p3}, Landroid/app/Notification$Colors;->flattenAlpha(II)I

    move-result v1

    return v1
.end method

.method private static blacklist flattenAlpha(II)I
    .registers 4
    .param p0, "color"    # I
    .param p1, "background"    # I

    .line 13809
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/16 v1, 0xff

    if-ne v0, v1, :cond_a

    move v0, p0

    goto :goto_e

    .line 13810
    :cond_a
    invoke-static {p0, p1}, Lcom/android/internal/util/ContrastColorUtil;->compositeColors(II)I

    move-result v0

    .line 13809
    :goto_e
    return v0
.end method

.method private static blacklist getColor(Landroid/content/res/TypedArray;II)I
    .registers 4
    .param p0, "ta"    # Landroid/content/res/TypedArray;
    .param p1, "index"    # I
    .param p2, "defValue"    # I

    .line 13672
    if-nez p0, :cond_4

    move v0, p2

    goto :goto_8

    :cond_4
    invoke-virtual {p0, p1, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    :goto_8
    return v0
.end method

.method private static blacklist obtainDayNightAttributes(Landroid/content/Context;[I)Landroid/content/res/TypedArray;
    .registers 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "attrs"    # [I

    .line 13661
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    if-nez v0, :cond_8

    .line 13662
    const/4 v0, 0x0

    return-object v0

    .line 13664
    :cond_8
    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v1, 0x10302e3

    invoke-direct {v0, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 13665
    invoke-virtual {v0}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    .line 13666
    .local v0, "theme":Landroid/content/res/Resources$Theme;
    invoke-virtual {v0, p1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public blacklist getBackgroundColor()I
    .registers 2

    .line 13815
    iget v0, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    return v0
.end method

.method public blacklist getContrastColor()I
    .registers 2

    .line 13871
    iget v0, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    return v0
.end method

.method public blacklist getErrorColor()I
    .registers 2

    .line 13876
    iget v0, p0, Landroid/app/Notification$Colors;->mErrorColor:I

    return v0
.end method

.method public blacklist getOnTertiaryAccentTextColor()I
    .registers 2

    .line 13853
    iget v0, p0, Landroid/app/Notification$Colors;->mOnTertiaryAccentTextColor:I

    return v0
.end method

.method public blacklist getOnTertiaryFixedAccentTextColor()I
    .registers 2

    .line 13863
    iget v0, p0, Landroid/app/Notification$Colors;->mOnTertiaryFixedAccentTextColor:I

    return v0
.end method

.method public blacklist getPrimaryAccentColor()I
    .registers 2

    .line 13838
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryAccentColor:I

    return v0
.end method

.method public blacklist getPrimaryTextColor()I
    .registers 2

    .line 13828
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    return v0
.end method

.method public blacklist getProtectionColor()I
    .registers 2

    .line 13823
    iget v0, p0, Landroid/app/Notification$Colors;->mProtectionColor:I

    return v0
.end method

.method public blacklist getRippleAlpha()I
    .registers 2

    .line 13881
    iget v0, p0, Landroid/app/Notification$Colors;->mRippleAlpha:I

    return v0
.end method

.method public blacklist getSecondaryAccentColor()I
    .registers 2

    .line 13843
    iget v0, p0, Landroid/app/Notification$Colors;->mSecondaryAccentColor:I

    return v0
.end method

.method public blacklist getSecondaryTextColor()I
    .registers 2

    .line 13833
    iget v0, p0, Landroid/app/Notification$Colors;->mSecondaryTextColor:I

    return v0
.end method

.method public blacklist getTertiaryAccentColor()I
    .registers 2

    .line 13848
    iget v0, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    return v0
.end method

.method public blacklist getTertiaryFixedDimAccentColor()I
    .registers 2

    .line 13858
    iget v0, p0, Landroid/app/Notification$Colors;->mTertiaryFixedDimAccentColor:I

    return v0
.end method

.method public blacklist resolvePalette(Landroid/content/Context;IZZ)V
    .registers 10
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "rawColor"    # I
    .param p3, "isColorized"    # Z
    .param p4, "nightMode"    # Z

    .line 13689
    iget v0, p0, Landroid/app/Notification$Colors;->mPaletteIsForRawColor:I

    if-ne v0, p2, :cond_d

    iget-boolean v0, p0, Landroid/app/Notification$Colors;->mPaletteIsForColorized:Z

    if-ne v0, p3, :cond_d

    iget-boolean v0, p0, Landroid/app/Notification$Colors;->mPaletteIsForNightMode:Z

    if-ne v0, p4, :cond_d

    .line 13692
    return-void

    .line 13694
    :cond_d
    iput p2, p0, Landroid/app/Notification$Colors;->mPaletteIsForRawColor:I

    .line 13695
    iput-boolean p3, p0, Landroid/app/Notification$Colors;->mPaletteIsForColorized:Z

    .line 13696
    iput-boolean p4, p0, Landroid/app/Notification$Colors;->mPaletteIsForNightMode:Z

    .line 13698
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_88

    .line 13699
    if-nez p2, :cond_3c

    .line 13700
    const v2, 0x11200bf

    filled-new-array {v2}, [I

    move-result-object v2

    .line 13701
    .local v2, "attrs":[I
    invoke-static {p1, v2}, Landroid/app/Notification$Colors;->obtainDayNightAttributes(Landroid/content/Context;[I)Landroid/content/res/TypedArray;

    move-result-object v3

    .line 13702
    .local v3, "ta":Landroid/content/res/TypedArray;
    :try_start_24
    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I
    :try_end_2a
    .catchall {:try_start_24 .. :try_end_2a} :catchall_30

    .line 13703
    if-eqz v3, :cond_2f

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->close()V

    .line 13704
    .end local v2    # "attrs":[I
    .end local v3    # "ta":Landroid/content/res/TypedArray;
    :cond_2f
    goto :goto_3e

    .line 13701
    .restart local v2    # "attrs":[I
    .restart local v3    # "ta":Landroid/content/res/TypedArray;
    :catchall_30
    move-exception v0

    if-eqz v3, :cond_3b

    :try_start_33
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    goto :goto_3b

    :catchall_37
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3b
    :goto_3b
    throw v0

    .line 13705
    .end local v2    # "attrs":[I
    .end local v3    # "ta":Landroid/content/res/TypedArray;
    :cond_3c
    iput p2, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    .line 13707
    :goto_3e
    iget v0, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    .line 13708
    invoke-static {p1, v0, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolvePrimaryColor(Landroid/content/Context;IZ)I

    move-result v0

    iget v1, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    .line 13707
    const-wide/high16 v2, 0x4012000000000000L    # 4.5

    invoke-static {v0, v1, v2, v3}, Lcom/android/internal/util/ContrastColorUtil;->findAlphaToMeetContrast(IID)I

    move-result v0

    iput v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    .line 13710
    iget v0, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    .line 13711
    invoke-static {p1, v0, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolveSecondaryColor(Landroid/content/Context;IZ)I

    move-result v0

    iget v1, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    .line 13710
    invoke-static {v0, v1, v2, v3}, Lcom/android/internal/util/ContrastColorUtil;->findAlphaToMeetContrast(IID)I

    move-result v0

    iput v0, p0, Landroid/app/Notification$Colors;->mSecondaryTextColor:I

    .line 13713
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    .line 13714
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mPrimaryAccentColor:I

    .line 13715
    iget v0, p0, Landroid/app/Notification$Colors;->mSecondaryTextColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mSecondaryAccentColor:I

    .line 13716
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    iget v1, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    invoke-static {v0, v1}, Landroid/app/Notification$Colors;->flattenAlpha(II)I

    move-result v0

    iput v0, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    .line 13717
    iget v0, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mOnTertiaryAccentTextColor:I

    .line 13718
    iget v0, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mTertiaryFixedDimAccentColor:I

    .line 13719
    iget v0, p0, Landroid/app/Notification$Colors;->mOnTertiaryAccentTextColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mOnTertiaryFixedAccentTextColor:I

    .line 13720
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mErrorColor:I

    .line 13721
    const/16 v0, 0x33

    iput v0, p0, Landroid/app/Notification$Colors;->mRippleAlpha:I

    goto/16 :goto_15e

    .line 13723
    :cond_88
    const/16 v2, 0xb

    new-array v2, v2, [I

    fill-array-data v2, :array_178

    .line 13736
    .restart local v2    # "attrs":[I
    invoke-static {p1, v2}, Landroid/app/Notification$Colors;->obtainDayNightAttributes(Landroid/content/Context;[I)Landroid/content/res/TypedArray;

    move-result-object v3

    .line 13737
    .restart local v3    # "ta":Landroid/content/res/TypedArray;
    if-eqz p4, :cond_97

    const/high16 v0, -0x1000000

    :cond_97
    :try_start_97
    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v0

    iput v0, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    .line 13738
    const/4 v0, 0x1

    invoke-static {v3, v0, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    .line 13739
    const/4 v1, 0x2

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mSecondaryTextColor:I

    .line 13740
    const/4 v1, 0x3

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mPrimaryAccentColor:I

    .line 13741
    const/4 v1, 0x4

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mSecondaryAccentColor:I

    .line 13742
    const/4 v1, 0x5

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    .line 13743
    const/4 v1, 0x6

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mOnTertiaryAccentTextColor:I

    .line 13744
    const/4 v1, 0x7

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mTertiaryFixedDimAccentColor:I

    .line 13745
    const/16 v1, 0x8

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mOnTertiaryFixedAccentTextColor:I

    .line 13746
    const/16 v1, 0x9

    invoke-static {v3, v1, v0}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mErrorColor:I

    .line 13747
    const/16 v1, 0xa

    const v4, 0x33ffffff

    invoke-static {v3, v1, v4}, Landroid/app/Notification$Colors;->getColor(Landroid/content/res/TypedArray;II)I

    move-result v1

    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mRippleAlpha:I
    :try_end_ed
    .catchall {:try_start_97 .. :try_end_ed} :catchall_16c

    .line 13748
    if-eqz v3, :cond_f2

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->close()V

    .line 13749
    .end local v3    # "ta":Landroid/content/res/TypedArray;
    :cond_f2
    iget v1, p0, Landroid/app/Notification$Colors;->mPrimaryAccentColor:I

    iget v3, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    invoke-static {p1, p2, v1, v3, p4}, Landroid/app/Notification$Colors;->calculateContrastColor(Landroid/content/Context;IIIZ)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    .line 13753
    iget v1, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    if-ne v1, v0, :cond_108

    .line 13754
    iget v1, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    invoke-static {p1, v1, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolvePrimaryColor(Landroid/content/Context;IZ)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    .line 13757
    :cond_108
    iget v1, p0, Landroid/app/Notification$Colors;->mSecondaryTextColor:I

    if-ne v1, v0, :cond_114

    .line 13758
    iget v1, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    invoke-static {p1, v1, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolveSecondaryColor(Landroid/content/Context;IZ)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mSecondaryTextColor:I

    .line 13761
    :cond_114
    iget v1, p0, Landroid/app/Notification$Colors;->mPrimaryAccentColor:I

    if-ne v1, v0, :cond_11c

    .line 13762
    iget v1, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    iput v1, p0, Landroid/app/Notification$Colors;->mPrimaryAccentColor:I

    .line 13764
    :cond_11c
    iget v1, p0, Landroid/app/Notification$Colors;->mSecondaryAccentColor:I

    if-ne v1, v0, :cond_124

    .line 13765
    iget v1, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    iput v1, p0, Landroid/app/Notification$Colors;->mSecondaryAccentColor:I

    .line 13767
    :cond_124
    iget v1, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    if-ne v1, v0, :cond_12c

    .line 13768
    iget v1, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    iput v1, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    .line 13770
    :cond_12c
    iget v1, p0, Landroid/app/Notification$Colors;->mOnTertiaryAccentTextColor:I

    const/16 v3, 0xff

    if-ne v1, v0, :cond_13e

    .line 13771
    iget v1, p0, Landroid/app/Notification$Colors;->mTertiaryAccentColor:I

    .line 13772
    invoke-static {p1, v1, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolvePrimaryColor(Landroid/content/Context;IZ)I

    move-result v1

    .line 13771
    invoke-static {v1, v3}, Lcom/android/internal/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mOnTertiaryAccentTextColor:I

    .line 13775
    :cond_13e
    iget v1, p0, Landroid/app/Notification$Colors;->mTertiaryFixedDimAccentColor:I

    if-ne v1, v0, :cond_146

    .line 13776
    iget v1, p0, Landroid/app/Notification$Colors;->mContrastColor:I

    iput v1, p0, Landroid/app/Notification$Colors;->mTertiaryFixedDimAccentColor:I

    .line 13778
    :cond_146
    iget v1, p0, Landroid/app/Notification$Colors;->mOnTertiaryFixedAccentTextColor:I

    if-ne v1, v0, :cond_156

    .line 13779
    iget v1, p0, Landroid/app/Notification$Colors;->mTertiaryFixedDimAccentColor:I

    .line 13780
    invoke-static {p1, v1, p4}, Lcom/android/internal/util/ContrastColorUtil;->resolvePrimaryColor(Landroid/content/Context;IZ)I

    move-result v1

    .line 13779
    invoke-static {v1, v3}, Lcom/android/internal/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v1

    iput v1, p0, Landroid/app/Notification$Colors;->mOnTertiaryFixedAccentTextColor:I

    .line 13783
    :cond_156
    iget v1, p0, Landroid/app/Notification$Colors;->mErrorColor:I

    if-ne v1, v0, :cond_15e

    .line 13784
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    iput v0, p0, Landroid/app/Notification$Colors;->mErrorColor:I

    .line 13788
    .end local v2    # "attrs":[I
    :cond_15e
    :goto_15e
    iget v0, p0, Landroid/app/Notification$Colors;->mPrimaryTextColor:I

    iget v1, p0, Landroid/app/Notification$Colors;->mBackgroundColor:I

    const v2, 0x3f666666    # 0.9f

    invoke-static {v0, v1, v2}, Lcom/android/internal/graphics/ColorUtils;->blendARGB(IIF)I

    move-result v0

    iput v0, p0, Landroid/app/Notification$Colors;->mProtectionColor:I

    .line 13789
    return-void

    .line 13736
    .restart local v2    # "attrs":[I
    .restart local v3    # "ta":Landroid/content/res/TypedArray;
    :catchall_16c
    move-exception v0

    if-eqz v3, :cond_177

    :try_start_16f
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->close()V
    :try_end_172
    .catchall {:try_start_16f .. :try_end_172} :catchall_173

    goto :goto_177

    :catchall_173
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_177
    :goto_177
    throw v0

    :array_178
    .array-data 4
        0x11200c6
        0x11200b1
        0x11200b3
        0x11200ba
        0x11200bf
        0x11200cd
        0x11200b4
        0x11200d0
        0x11200b6
        0x1010543
        0x101042c
    .end array-data
.end method
