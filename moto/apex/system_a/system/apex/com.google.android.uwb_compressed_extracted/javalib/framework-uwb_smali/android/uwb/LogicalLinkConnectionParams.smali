.class public final Landroid/uwb/LogicalLinkConnectionParams;
.super Ljava/lang/Object;
.source "LogicalLinkConnectionParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/LogicalLinkConnectionParams$Builder;,
        Landroid/uwb/LogicalLinkConnectionParams$ControlField;
    }
.end annotation


# static fields
.field public static final whitelist CONTROL_FIELD_LINK_TIMEOUT:I = 0x20

.field public static final whitelist CONTROL_FIELD_MAX_LL_PDU_SIZE:I = 0x2

.field public static final whitelist CONTROL_FIELD_MAX_LL_SDU_SIZE:I = 0x1

.field public static final blacklist CONTROL_FIELD_MAX_TRANSCEIVE_LL_SDU_SIZE:I = 0x80

.field public static final whitelist CONTROL_FIELD_PORT:I = 0x40

.field public static final whitelist CONTROL_FIELD_RECEIVE_WINDOW_SIZE:I = 0x8

.field public static final whitelist CONTROL_FIELD_REPEAT_COUNT_MAX:I = 0x10

.field public static final whitelist CONTROL_FIELD_TRANSMIT_WINDOW_SIZE:I = 0x4

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/uwb/LogicalLinkConnectionParams;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mControlField:I

.field private final blacklist mDestinationPort:I

.field private final blacklist mLinkTimeout:I

.field private final blacklist mMaxLinkLayerPduSize:I

.field private final blacklist mMaxLinkLayerSduSize:I

.field private final blacklist mMaxLinkLayerTransceiveSduSize:I

.field private final blacklist mReceiveWindowSize:I

.field private final blacklist mRepeatCountMax:I

.field private final blacklist mSourcePort:I

.field private final blacklist mStatus:I

.field private final blacklist mTransmitWindowSize:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 312
    new-instance v0, Landroid/uwb/LogicalLinkConnectionParams$1;

    invoke-direct {v0}, Landroid/uwb/LogicalLinkConnectionParams$1;-><init>()V

    sput-object v0, Landroid/uwb/LogicalLinkConnectionParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/uwb/LogicalLinkConnectionParams$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmStatus(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mStatus:I

    .line 117
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmControlField(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    .line 118
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmMaxLinkLayerSduSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerSduSize:I

    .line 119
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmMaxLinkLayerPduSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerPduSize:I

    .line 120
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmTransmitWindowSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mTransmitWindowSize:I

    .line 121
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmReceiveWindowSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mReceiveWindowSize:I

    .line 122
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmRepeatCountMax(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mRepeatCountMax:I

    .line 123
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmLinkTimeout(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mLinkTimeout:I

    .line 124
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmDestinationPort(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mDestinationPort:I

    .line 125
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmSourcePort(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mSourcePort:I

    .line 126
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->-$$Nest$fgetmMaxLinkLayerTransceiveSduSize(Landroid/uwb/LogicalLinkConnectionParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    .line 127
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/uwb/LogicalLinkConnectionParams$Builder;Landroid/uwb/LogicalLinkConnectionParams-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/uwb/LogicalLinkConnectionParams;-><init>(Landroid/uwb/LogicalLinkConnectionParams$Builder;)V

    return-void
.end method

.method private blacklist hasMaxTransceiveSduSize()Z
    .registers 2

    .line 252
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 337
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 342
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 343
    :cond_4
    instance-of v1, p1, Landroid/uwb/LogicalLinkConnectionParams;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 344
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/uwb/LogicalLinkConnectionParams;

    .line 345
    .local v1, "other":Landroid/uwb/LogicalLinkConnectionParams;
    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mStatus:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mStatus:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerSduSize:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerSduSize:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerPduSize:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerPduSize:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mTransmitWindowSize:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mTransmitWindowSize:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mReceiveWindowSize:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mReceiveWindowSize:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mRepeatCountMax:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mRepeatCountMax:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mLinkTimeout:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mLinkTimeout:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mDestinationPort:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mDestinationPort:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mSourcePort:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mSourcePort:I

    if-ne v3, v4, :cond_50

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    if-ne v3, v4, :cond_50

    goto :goto_51

    :cond_50
    move v0, v2

    :goto_51
    return v0
.end method

.method public whitelist getDestinationPort()I
    .registers 2

    .line 232
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mDestinationPort:I

    return v0
.end method

.method public whitelist getLinkTimeout()I
    .registers 2

    .line 218
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mLinkTimeout:I

    return v0
.end method

.method public whitelist getMaxLinkLayerPduSize()I
    .registers 2

    .line 162
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerPduSize:I

    return v0
.end method

.method public whitelist getMaxLinkLayerSduSize()I
    .registers 2

    .line 148
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerSduSize:I

    return v0
.end method

.method public blacklist getMaxReceiveSduSize()I
    .registers 3

    .line 290
    invoke-direct {p0}, Landroid/uwb/LogicalLinkConnectionParams;->hasMaxTransceiveSduSize()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 294
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    shr-int/lit8 v0, v0, 0x4

    and-int/lit8 v0, v0, 0xf

    return v0

    .line 291
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MaxTransceiveSduSize is not present"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getMaxTransmitSduSize()I
    .registers 3

    .line 269
    invoke-direct {p0}, Landroid/uwb/LogicalLinkConnectionParams;->hasMaxTransceiveSduSize()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 273
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    and-int/lit8 v0, v0, 0xf

    return v0

    .line 270
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MaxTransceiveSduSize is not present"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getReceiveWindowSize()I
    .registers 2

    .line 190
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mReceiveWindowSize:I

    return v0
.end method

.method public whitelist getRepeatCountMax()I
    .registers 2

    .line 204
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mRepeatCountMax:I

    return v0
.end method

.method public whitelist getSourcePort()I
    .registers 2

    .line 246
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mSourcePort:I

    return v0
.end method

.method public whitelist getStatus()I
    .registers 2

    .line 134
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mStatus:I

    return v0
.end method

.method public whitelist getTransmitWindowSize()I
    .registers 2

    .line 176
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mTransmitWindowSize:I

    return v0
.end method

.method public whitelist hasDestinationPort()Z
    .registers 2

    .line 223
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist hasLinkTimeout()Z
    .registers 2

    .line 209
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist hasMaxLinkLayerPduSize()Z
    .registers 2

    .line 153
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist hasMaxLinkLayerSduSize()Z
    .registers 3

    .line 139
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    return v1
.end method

.method public whitelist hasReceiveWindowSize()Z
    .registers 2

    .line 181
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist hasRepeatCountMax()Z
    .registers 2

    .line 195
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist hasSourcePort()Z
    .registers 2

    .line 237
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist hasTransmitWindowSize()Z
    .registers 2

    .line 167
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 13

    .line 360
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mStatus:I

    .line 361
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    .line 362
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerSduSize:I

    .line 363
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerPduSize:I

    .line 364
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mTransmitWindowSize:I

    .line 365
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mReceiveWindowSize:I

    .line 366
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mRepeatCountMax:I

    .line 367
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mLinkTimeout:I

    .line 368
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mDestinationPort:I

    .line 369
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mSourcePort:I

    .line 370
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    .line 371
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array/range {v1 .. v11}, [Ljava/lang/Object;

    move-result-object v0

    .line 360
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LogicalLinkConnectionParams{status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", controlField="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxLinkLayerSduSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerSduSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxLinkLayerPduSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerPduSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", transmitWindowSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mTransmitWindowSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", receiveWindowSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mReceiveWindowSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", repeatCountMax="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mRepeatCountMax:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", linkTimeout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mLinkTimeout:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", destinationPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mDestinationPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sourcePort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mSourcePort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxTransceiveSduSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 299
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mStatus:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 300
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mControlField:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 301
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerSduSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 302
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerPduSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 303
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mTransmitWindowSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 304
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mReceiveWindowSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 305
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mRepeatCountMax:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 306
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mLinkTimeout:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 307
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mDestinationPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 308
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mSourcePort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 309
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionParams;->mMaxLinkLayerTransceiveSduSize:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 310
    return-void
.end method
