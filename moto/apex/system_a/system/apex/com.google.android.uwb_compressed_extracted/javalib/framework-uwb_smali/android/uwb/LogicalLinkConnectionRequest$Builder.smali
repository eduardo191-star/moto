.class public final Landroid/uwb/LogicalLinkConnectionRequest$Builder;
.super Ljava/lang/Object;
.source "LogicalLinkConnectionRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/LogicalLinkConnectionRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mConnectId:I

.field private blacklist mLinkLayerModeSelector:I

.field private blacklist mMaxSduSizeLength:I

.field private blacklist mMaxSduSizeValue:I

.field private blacklist mSourceAddress:[B


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmConnectId(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mConnectId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLinkLayerModeSelector(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mLinkLayerModeSelector:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxSduSizeLength(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mMaxSduSizeLength:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxSduSizeValue(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I
    .registers 1

    iget p0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mMaxSduSizeValue:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSourceAddress(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mSourceAddress:[B

    return-object p0
.end method

.method public constructor whitelist <init>(IILandroid/uwb/UwbAddress;)V
    .registers 5
    .param p1, "connectId"    # I
    .param p2, "linkLayerModeSelector"    # I
    .param p3, "sourceAddress"    # Landroid/uwb/UwbAddress;

    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mSourceAddress:[B

    .line 195
    const/4 v0, 0x0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mMaxSduSizeLength:I

    .line 196
    const/4 v0, -0x1

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mMaxSduSizeValue:I

    .line 209
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mConnectId:I

    .line 210
    iput p2, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mLinkLayerModeSelector:I

    .line 211
    invoke-virtual {p3}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v0

    iput-object v0, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mSourceAddress:[B

    .line 212
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/uwb/LogicalLinkConnectionRequest;
    .registers 3

    .line 256
    new-instance v0, Landroid/uwb/LogicalLinkConnectionRequest;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/uwb/LogicalLinkConnectionRequest;-><init>(Landroid/uwb/LogicalLinkConnectionRequest$Builder;Landroid/uwb/LogicalLinkConnectionRequest-IA;)V

    return-object v0
.end method

.method public blacklist setMaxSduSizeLength(I)Landroid/uwb/LogicalLinkConnectionRequest$Builder;
    .registers 2
    .param p1, "maxSduSizeLength"    # I

    .line 230
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mMaxSduSizeLength:I

    .line 231
    return-object p0
.end method

.method public blacklist setMaxSduSizeValue(I)Landroid/uwb/LogicalLinkConnectionRequest$Builder;
    .registers 2
    .param p1, "maxSduSizeValue"    # I

    .line 247
    iput p1, p0, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->mMaxSduSizeValue:I

    .line 248
    return-object p0
.end method
