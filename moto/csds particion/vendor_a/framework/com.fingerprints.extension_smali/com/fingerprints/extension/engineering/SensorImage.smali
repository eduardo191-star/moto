.class public Lcom/fingerprints/extension/engineering/SensorImage;
.super Ljava/lang/Object;
.source "SensorImage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    }
.end annotation


# instance fields
.field private mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

.field private mHeight:I

.field private mPixels:[B

.field private mWidth:I


# direct methods
.method public constructor <init>(Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;II[B)V
    .registers 5
    .param p1, "bitsPerPixel"    # Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "pixels"    # [B

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    .line 41
    iput p2, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mWidth:I

    .line 42
    iput p3, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mHeight:I

    .line 43
    iput-object p4, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mPixels:[B

    .line 44
    return-void
.end method


# virtual methods
.method public getBitsPerPixel()Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    return-object v0
.end method

.method public getHeight()I
    .registers 2

    .line 64
    iget v0, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mHeight:I

    return v0
.end method

.method public getPixels()[B
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mPixels:[B

    return-object v0
.end method

.method public getWidth()I
    .registers 2

    .line 57
    iget v0, p0, Lcom/fingerprints/extension/engineering/SensorImage;->mWidth:I

    return v0
.end method
