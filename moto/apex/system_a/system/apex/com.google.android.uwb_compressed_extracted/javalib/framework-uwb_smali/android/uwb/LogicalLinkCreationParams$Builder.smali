.class public final Landroid/uwb/LogicalLinkCreationParams$Builder;
.super Ljava/lang/Object;
.source "LogicalLinkCreationParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/LogicalLinkCreationParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDestinationAddress:[B

.field private blacklist mLinkLayerModeSelector:I

.field private blacklist mLogicalLinkClassLength:I

.field private blacklist mMaxSduSizeValue:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDestinationAddress(Landroid/uwb/LogicalLinkCreationParams$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mDestinationAddress:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLinkLayerModeSelector(Landroid/uwb/LogicalLinkCreationParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mLinkLayerModeSelector:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLogicalLinkClassLength(Landroid/uwb/LogicalLinkCreationParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mLogicalLinkClassLength:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxSduSizeValue(Landroid/uwb/LogicalLinkCreationParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mMaxSduSizeValue:I

    return p0
.end method

.method public constructor whitelist <init>(ILandroid/uwb/UwbAddress;)V
    .registers 8
    .param p1, "linkLayerModeSelector"    # I
    .param p2, "destinationAddress"    # Landroid/uwb/UwbAddress;

    .line 404
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 393
    const/16 v0, 0x8

    new-array v1, v0, [B

    iput-object v1, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mDestinationAddress:[B

    .line 394
    const/4 v1, 0x0

    iput v1, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mLogicalLinkClassLength:I

    .line 395
    iput v1, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mMaxSduSizeValue:I

    .line 405
    iput p1, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mLinkLayerModeSelector:I

    .line 406
    invoke-virtual {p2}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v2

    .line 408
    .local v2, "addressBytes":[B
    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_20

    .line 410
    new-array v0, v0, [B

    .line 411
    .local v0, "extendedAddress":[B
    invoke-static {v2, v1, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 413
    iput-object v0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mDestinationAddress:[B

    .line 414
    .end local v0    # "extendedAddress":[B
    goto :goto_22

    .line 415
    :cond_20
    iput-object v2, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mDestinationAddress:[B

    .line 417
    :goto_22
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/uwb/LogicalLinkCreationParams;
    .registers 3

    .line 468
    new-instance v0, Landroid/uwb/LogicalLinkCreationParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/uwb/LogicalLinkCreationParams;-><init>(Landroid/uwb/LogicalLinkCreationParams$Builder;Landroid/uwb/LogicalLinkCreationParams-IA;)V

    return-object v0
.end method

.method public whitelist setLogicalLinkClassLength(I)Landroid/uwb/LogicalLinkCreationParams$Builder;
    .registers 2
    .param p1, "logicalLinkClassLength"    # I

    .line 436
    iput p1, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mLogicalLinkClassLength:I

    .line 437
    return-object p0
.end method

.method public blacklist setMaxSduReceiveSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;
    .registers 4
    .param p1, "maxSduReceiveSize"    # I

    .line 462
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mMaxSduSizeValue:I

    and-int/lit8 v0, v0, 0xf

    and-int/lit8 v1, p1, 0xf

    shl-int/lit8 v1, v1, 0x4

    or-int/2addr v0, v1

    iput v0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mMaxSduSizeValue:I

    .line 463
    return-object p0
.end method

.method public blacklist setMaxSduTransmitSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;
    .registers 4
    .param p1, "maxSduTransmitSize"    # I

    .line 449
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mMaxSduSizeValue:I

    and-int/lit16 v0, v0, 0xf0

    and-int/lit8 v1, p1, 0xf

    or-int/2addr v0, v1

    iput v0, p0, Landroid/uwb/LogicalLinkCreationParams$Builder;->mMaxSduSizeValue:I

    .line 450
    return-object p0
.end method
