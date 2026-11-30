.class public final Landroid/graphics/pdf/component/PdfPageImageObject;
.super Landroid/graphics/pdf/component/PdfPageObject;
.source "PdfPageImageObject.java"


# instance fields
.field private blacklist mBitmap:Landroid/graphics/Bitmap;


# direct methods
.method public constructor whitelist <init>(Landroid/graphics/Bitmap;)V
    .registers 4
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .line 41
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Landroid/graphics/pdf/component/PdfPageObject;-><init>(I)V

    .line 42
    const-string v0, "Bitmap should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 43
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    const-string v1, "Bitmap should be of type ARGB_8888"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 45
    iput-object p1, p0, Landroid/graphics/pdf/component/PdfPageImageObject;->mBitmap:Landroid/graphics/Bitmap;

    .line 46
    return-void
.end method


# virtual methods
.method public whitelist getBitmap()Landroid/graphics/Bitmap;
    .registers 2

    .line 55
    iget-object v0, p0, Landroid/graphics/pdf/component/PdfPageImageObject;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public whitelist setBitmap(Landroid/graphics/Bitmap;)V
    .registers 4
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .line 65
    const-string v0, "Bitmap should not be null"

    invoke-static {p1, v0}, Landroid/graphics/pdf/utils/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 66
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    const-string v1, "Bitmap should be of type ARGB_8888"

    invoke-static {v0, v1}, Landroid/graphics/pdf/utils/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 68
    iput-object p1, p0, Landroid/graphics/pdf/component/PdfPageImageObject;->mBitmap:Landroid/graphics/Bitmap;

    .line 69
    return-void
.end method
