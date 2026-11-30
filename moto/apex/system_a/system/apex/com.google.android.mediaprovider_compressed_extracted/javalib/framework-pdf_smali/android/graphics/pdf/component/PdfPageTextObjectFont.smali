.class public Landroid/graphics/pdf/component/PdfPageTextObjectFont;
.super Ljava/lang/Object;
.source "PdfPageTextObjectFont.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/graphics/pdf/component/PdfPageTextObjectFont$FontFamily;
    }
.end annotation


# static fields
.field public static final whitelist FONT_FAMILY_COURIER:I = 0x0

.field public static final whitelist FONT_FAMILY_HELVETICA:I = 0x1

.field public static final whitelist FONT_FAMILY_SYMBOL:I = 0x2

.field public static final whitelist FONT_FAMILY_TIMES_NEW_ROMAN:I = 0x3


# instance fields
.field private blacklist mFontFamily:I

.field private blacklist mIsBold:Z

.field private blacklist mIsItalic:Z


# direct methods
.method public constructor whitelist <init>(IZZ)V
    .registers 6
    .param p1, "fontFamily"    # I
    .param p2, "isBold"    # Z
    .param p3, "isItalic"    # Z

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-direct {p0, p1}, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->isValidFontFamily(I)Z

    move-result v0

    const-string v1, "FontFamily is invalid"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 69
    iput p1, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mFontFamily:I

    .line 70
    iput-boolean p2, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsBold:Z

    .line 71
    iput-boolean p3, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsItalic:Z

    .line 72
    return-void
.end method

.method public constructor whitelist <init>(Landroid/graphics/pdf/component/PdfPageTextObjectFont;)V
    .registers 3
    .param p1, "font"    # Landroid/graphics/pdf/component/PdfPageTextObjectFont;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    const-string v0, "Font should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 82
    invoke-virtual {p1}, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->getFontFamily()I

    move-result v0

    iput v0, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mFontFamily:I

    .line 83
    invoke-virtual {p1}, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->isBold()Z

    move-result v0

    iput-boolean v0, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsBold:Z

    .line 84
    invoke-virtual {p1}, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->isItalic()Z

    move-result v0

    iput-boolean v0, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsItalic:Z

    .line 85
    return-void
.end method

.method private blacklist isValidFontFamily(I)Z
    .registers 4
    .param p1, "fontFamily"    # I

    .line 157
    const/4 v0, 0x1

    if-eqz p1, :cond_d

    if-eq p1, v0, :cond_d

    const/4 v1, 0x2

    if-eq p1, v1, :cond_d

    const/4 v1, 0x3

    if-ne p1, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :cond_d
    :goto_d
    return v0
.end method


# virtual methods
.method public whitelist getFontFamily()I
    .registers 2

    .line 94
    iget v0, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mFontFamily:I

    return v0
.end method

.method public whitelist isBold()Z
    .registers 2

    .line 113
    iget-boolean v0, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsBold:Z

    return v0
.end method

.method public whitelist isItalic()Z
    .registers 2

    .line 131
    iget-boolean v0, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsItalic:Z

    return v0
.end method

.method public whitelist setBold(Z)V
    .registers 2
    .param p1, "bold"    # Z

    .line 122
    iput-boolean p1, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsBold:Z

    .line 123
    return-void
.end method

.method public whitelist setFontFamily(I)V
    .registers 4
    .param p1, "fontFamily"    # I

    .line 103
    invoke-direct {p0, p1}, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->isValidFontFamily(I)Z

    move-result v0

    const-string v1, "FontFamily is invalid"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 104
    iput p1, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mFontFamily:I

    .line 105
    return-void
.end method

.method public whitelist setItalic(Z)V
    .registers 2
    .param p1, "italic"    # Z

    .line 140
    iput-boolean p1, p0, Landroid/graphics/pdf/component/PdfPageTextObjectFont;->mIsItalic:Z

    .line 141
    return-void
.end method
