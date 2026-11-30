.class public final Landroid/uwb/LogicalLinkConnectionParams$Builder;
.super Ljava/lang/Object;
.source "LogicalLinkConnectionParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/LogicalLinkConnectionParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mControlField:I

.field private blacklist mDestinationPort:I

.field private blacklist mLinkTimeout:I

.field private blacklist mMaxLinkLayerPduSize:I

.field private blacklist mMaxLinkLayerSduSize:I

.field private blacklist mMaxLinkLayerTransceiveSduSize:I

.field private blacklist mReceiveWindowSize:I

.field private blacklist mRepeatCountMax:I

.field private blacklist mSourcePort:I

.field private final blacklist mStatus:I

.field private blacklist mTransmitWindowSize:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmControlField(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mControlField:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDestinationPort(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mDestinationPort:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLinkTimeout(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mLinkTimeout:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxLinkLayerPduSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mMaxLinkLayerPduSize:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxLinkLayerSduSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mMaxLinkLayerSduSize:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxLinkLayerTransceiveSduSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mMaxLinkLayerTransceiveSduSize:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmReceiveWindowSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mReceiveWindowSize:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRepeatCountMax(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mRepeatCountMax:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSourcePort(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mSourcePort:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmStatus(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mStatus:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTransmitWindowSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mTransmitWindowSize:I

    return p0
.end method

.method public constructor whitelist <init>(II)V
    .registers 3
    .param p1, "status"    # I
    .param p2, "controlField"    # I

    .line 405
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 406
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mStatus:I

    .line 407
    iput p2, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mControlField:I

    .line 408
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/uwb/LogicalLinkConnectionParams;
    .registers 3

    .line 467
    new-instance v0, Landroid/uwb/LogicalLinkConnectionParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/uwb/LogicalLinkConnectionParams;-><init>(Landroid/uwb/LogicalLinkConnectionParams$Builder;Landroid/uwb/LogicalLinkConnectionParams-IA;)V

    return-object v0
.end method

.method public whitelist setDestinationPort(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 448
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mDestinationPort:I

    .line 449
    return-object p0
.end method

.method public whitelist setLinkTimeout(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 442
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mLinkTimeout:I

    .line 443
    return-object p0
.end method

.method public whitelist setMaxLinkLayerPduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 418
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mMaxLinkLayerPduSize:I

    .line 419
    return-object p0
.end method

.method public whitelist setMaxLinkLayerSduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 412
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mMaxLinkLayerSduSize:I

    .line 413
    return-object p0
.end method

.method public blacklist setMaxTransceiveSduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 461
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mMaxLinkLayerTransceiveSduSize:I

    .line 462
    return-object p0
.end method

.method public whitelist setReceiveWindowSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 430
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mReceiveWindowSize:I

    .line 431
    return-object p0
.end method

.method public whitelist setRepeatCountMax(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 436
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mRepeatCountMax:I

    .line 437
    return-object p0
.end method

.method public whitelist setSourcePort(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 454
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mSourcePort:I

    .line 455
    return-object p0
.end method

.method public whitelist setTransmitWindowSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;
    .registers 2
    .param p1, "value"    # I

    .line 424
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionParams$Builder;->mTransmitWindowSize:I

    .line 425
    return-object p0
.end method
