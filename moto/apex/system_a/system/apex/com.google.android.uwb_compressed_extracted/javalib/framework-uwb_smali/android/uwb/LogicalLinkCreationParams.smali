.class public final Landroid/uwb/LogicalLinkCreationParams;
.super Ljava/lang/Object;
.source "LogicalLinkCreationParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/LogicalLinkCreationParams$Builder;,
        Landroid/uwb/LogicalLinkCreationParams$LogicalLinkClosureReason;,
        Landroid/uwb/LogicalLinkCreationParams$SduSizeIndex;,
        Landroid/uwb/LogicalLinkCreationParams$LogicalLinkStatusCode;,
        Landroid/uwb/LogicalLinkCreationParams$LinkLayerMode;
    }
.end annotation


# static fields
.field public static final whitelist CONNECT_ID_UNSPECIFIED:I = -0x1

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/uwb/LogicalLinkCreationParams;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist LINK_LAYER_MODE_CONNECTIONLESS_NON_SECURE:I = 0x0

.field public static final whitelist LINK_LAYER_MODE_CONNECTIONLESS_SECURE:I = 0x1

.field public static final whitelist LINK_LAYER_MODE_CONNECTIONLESS_UWBS_TO_UWBS:I = 0x4

.field public static final whitelist LINK_LAYER_MODE_CONNECTION_ORIENTED_NON_SECURE:I = 0x2

.field public static final whitelist LINK_LAYER_MODE_CONNECTION_ORIENTED_SECURE:I = 0x3

.field public static final whitelist LINK_LAYER_MODE_CONNECTION_ORIENTED_UWBS_UWBS:I = 0x5

.field public static final whitelist LOGICAL_LINK_CLOSE_REASON_HOST:I = 0x5

.field public static final whitelist LOGICAL_LINK_CLOSE_REASON_REMOTE:I = 0x0

.field public static final whitelist LOGICAL_LINK_CLOSE_REASON_SECURE_COMPONENT:I = 0x3

.field public static final whitelist LOGICAL_LINK_CLOSE_REASON_TIMEOUT:I = 0x1

.field public static final whitelist LOGICAL_LINK_CLOSE_REASON_TRANSMISSION_ERROR:I = 0x2

.field public static final whitelist LOGICAL_LINK_CLOSE_REASON_UNKNOWN:I = 0x4

.field public static final blacklist LOGICAL_LINK_CLOSE_RX_SDU_TOO_LARGE:I = 0x6

.field public static final whitelist LOGICAL_LINK_STATUS_FAILED:I = 0x1

.field public static final whitelist LOGICAL_LINK_STATUS_OK:I = 0x0

.field public static final blacklist SDU_SIZE_1024_BYTES:I = 0x7

.field public static final blacklist SDU_SIZE_128_BYTES:I = 0x1

.field public static final blacklist SDU_SIZE_1536_BYTES:I = 0x8

.field public static final blacklist SDU_SIZE_16384_BYTES:I = 0xc

.field public static final blacklist SDU_SIZE_192_BYTES:I = 0x2

.field public static final blacklist SDU_SIZE_2048_BYTES:I = 0x9

.field public static final blacklist SDU_SIZE_256_BYTES:I = 0x3

.field public static final blacklist SDU_SIZE_32768_BYTES:I = 0xd

.field public static final blacklist SDU_SIZE_384_BYTES:I = 0x4

.field public static final blacklist SDU_SIZE_4096_BYTES:I = 0xa

.field public static final blacklist SDU_SIZE_512_BYTES:I = 0x5

.field public static final blacklist SDU_SIZE_64_BYTES:I = 0x0

.field public static final blacklist SDU_SIZE_760_BYTES:I = 0x6

.field public static final blacklist SDU_SIZE_8192_BYTES:I = 0xb


# instance fields
.field private final blacklist mDestinationAddress:[B

.field private final blacklist mLinkLayerModeSelector:I

.field private final blacklist mLogicalLinkClassLength:I

.field private blacklist mMaxSduSizeValue:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 362
    new-instance v0, Landroid/uwb/LogicalLinkCreationParams$1;

    invoke-direct {v0}, Landroid/uwb/LogicalLinkCreationParams$1;-><init>()V

    sput-object v0, Landroid/uwb/LogicalLinkCreationParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/uwb/LogicalLinkCreationParams$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/uwb/LogicalLinkCreationParams$Builder;

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 255
    invoke-static {p1}, Landroid/uwb/LogicalLinkCreationParams$Builder;->-$$Nest$fgetmLinkLayerModeSelector(Landroid/uwb/LogicalLinkCreationParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mLinkLayerModeSelector:I

    .line 256
    invoke-static {p1}, Landroid/uwb/LogicalLinkCreationParams$Builder;->-$$Nest$fgetmDestinationAddress(Landroid/uwb/LogicalLinkCreationParams$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mDestinationAddress:[B

    .line 257
    invoke-static {p1}, Landroid/uwb/LogicalLinkCreationParams$Builder;->-$$Nest$fgetmLogicalLinkClassLength(Landroid/uwb/LogicalLinkCreationParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mLogicalLinkClassLength:I

    .line 258
    invoke-static {p1}, Landroid/uwb/LogicalLinkCreationParams$Builder;->-$$Nest$fgetmMaxSduSizeValue(Landroid/uwb/LogicalLinkCreationParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mMaxSduSizeValue:I

    .line 259
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/uwb/LogicalLinkCreationParams$Builder;Landroid/uwb/LogicalLinkCreationParams-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/uwb/LogicalLinkCreationParams;-><init>(Landroid/uwb/LogicalLinkCreationParams$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 338
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 314
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 315
    return v0

    .line 317
    :cond_4
    instance-of v1, p1, Landroid/uwb/LogicalLinkCreationParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_2b

    .line 318
    move-object v1, p1

    check-cast v1, Landroid/uwb/LogicalLinkCreationParams;

    .line 319
    .local v1, "other":Landroid/uwb/LogicalLinkCreationParams;
    iget v3, p0, Landroid/uwb/LogicalLinkCreationParams;->mLinkLayerModeSelector:I

    iget v4, v1, Landroid/uwb/LogicalLinkCreationParams;->mLinkLayerModeSelector:I

    if-ne v3, v4, :cond_29

    iget-object v3, p0, Landroid/uwb/LogicalLinkCreationParams;->mDestinationAddress:[B

    iget-object v4, v1, Landroid/uwb/LogicalLinkCreationParams;->mDestinationAddress:[B

    .line 320
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_29

    iget v3, p0, Landroid/uwb/LogicalLinkCreationParams;->mLogicalLinkClassLength:I

    iget v4, v1, Landroid/uwb/LogicalLinkCreationParams;->mLogicalLinkClassLength:I

    if-ne v3, v4, :cond_29

    iget v3, p0, Landroid/uwb/LogicalLinkCreationParams;->mMaxSduSizeValue:I

    iget v4, v1, Landroid/uwb/LogicalLinkCreationParams;->mMaxSduSizeValue:I

    if-ne v3, v4, :cond_29

    goto :goto_2a

    :cond_29
    move v0, v2

    .line 319
    :goto_2a
    return v0

    .line 324
    .end local v1    # "other":Landroid/uwb/LogicalLinkCreationParams;
    :cond_2b
    return v2
.end method

.method public whitelist getDestinationAddress()[B
    .registers 2

    .line 280
    iget-object v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mDestinationAddress:[B

    return-object v0
.end method

.method public whitelist getLinkLayerModeSelector()I
    .registers 2

    .line 268
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mLinkLayerModeSelector:I

    return v0
.end method

.method public whitelist getLogicalLinkClassLength()I
    .registers 2

    .line 294
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mLogicalLinkClassLength:I

    return v0
.end method

.method public blacklist getMaxSduSizeValue()I
    .registers 2

    .line 306
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mMaxSduSizeValue:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 332
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mLinkLayerModeSelector:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/LogicalLinkCreationParams;->mDestinationAddress:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/uwb/LogicalLinkCreationParams;->mLogicalLinkClassLength:I

    .line 333
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/uwb/LogicalLinkCreationParams;->mMaxSduSizeValue:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 332
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LogicalLinkCreationParams{linkLayerModeSelector="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkCreationParams;->mLinkLayerModeSelector:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", destinationAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/LogicalLinkCreationParams;->mDestinationAddress:[B

    .line 348
    invoke-static {v1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", logicalLinkClassLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkCreationParams;->mLogicalLinkClassLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxSduSizeValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkCreationParams;->mMaxSduSizeValue:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 346
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 356
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mLinkLayerModeSelector:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 357
    iget-object v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mDestinationAddress:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 358
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mLogicalLinkClassLength:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 359
    iget v0, p0, Landroid/uwb/LogicalLinkCreationParams;->mMaxSduSizeValue:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 360
    return-void
.end method
