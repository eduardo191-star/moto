.class public final Landroid/uwb/LogicalLinkConnectionRequest;
.super Ljava/lang/Object;
.source "LogicalLinkConnectionRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/LogicalLinkConnectionRequest$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/uwb/LogicalLinkConnectionRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mConnectId:I

.field private final blacklist mLinkLayerModeSelector:I

.field private final blacklist mMaxSduSizeLength:I

.field private final blacklist mMaxSduSizeValue:I

.field private final blacklist mSourceAddress:[B


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 164
    new-instance v0, Landroid/uwb/LogicalLinkConnectionRequest$1;

    invoke-direct {v0}, Landroid/uwb/LogicalLinkConnectionRequest$1;-><init>()V

    sput-object v0, Landroid/uwb/LogicalLinkConnectionRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/uwb/LogicalLinkConnectionRequest$Builder;

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->-$$Nest$fgetmConnectId(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mConnectId:I

    .line 59
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->-$$Nest$fgetmLinkLayerModeSelector(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mLinkLayerModeSelector:I

    .line 60
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->-$$Nest$fgetmSourceAddress(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mSourceAddress:[B

    .line 61
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->-$$Nest$fgetmMaxSduSizeLength(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeLength:I

    .line 62
    invoke-static {p1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->-$$Nest$fgetmMaxSduSizeValue(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)I

    move-result v0

    iput v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    .line 63
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/uwb/LogicalLinkConnectionRequest$Builder;Landroid/uwb/LogicalLinkConnectionRequest-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/uwb/LogicalLinkConnectionRequest;-><init>(Landroid/uwb/LogicalLinkConnectionRequest$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 152
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 262
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 263
    :cond_4
    instance-of v1, p1, Landroid/uwb/LogicalLinkConnectionRequest;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 264
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/uwb/LogicalLinkConnectionRequest;

    .line 265
    .local v1, "other":Landroid/uwb/LogicalLinkConnectionRequest;
    iget v3, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mConnectId:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionRequest;->mConnectId:I

    if-ne v3, v4, :cond_30

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mLinkLayerModeSelector:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionRequest;->mLinkLayerModeSelector:I

    if-ne v3, v4, :cond_30

    iget-object v3, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mSourceAddress:[B

    iget-object v4, v1, Landroid/uwb/LogicalLinkConnectionRequest;->mSourceAddress:[B

    .line 267
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_30

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeLength:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeLength:I

    if-ne v3, v4, :cond_30

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    iget v4, v1, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    if-ne v3, v4, :cond_30

    goto :goto_31

    :cond_30
    move v0, v2

    .line 265
    :goto_31
    return v0
.end method

.method public whitelist getConnectId()I
    .registers 2

    .line 71
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mConnectId:I

    return v0
.end method

.method public whitelist getLinkLayerModeSelector()I
    .registers 2

    .line 84
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mLinkLayerModeSelector:I

    return v0
.end method

.method public blacklist getMaxReceiveSduSize()I
    .registers 3

    .line 143
    invoke-virtual {p0}, Landroid/uwb/LogicalLinkConnectionRequest;->getMaxSduSizeLength()I

    move-result v0

    if-eqz v0, :cond_d

    .line 147
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    shr-int/lit8 v0, v0, 0x4

    and-int/lit8 v0, v0, 0xf

    return v0

    .line 144
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mMaxSduSizeValue is not present"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getMaxSduSizeLength()I
    .registers 2

    .line 105
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeLength:I

    return v0
.end method

.method public blacklist getMaxTransmitSduSize()I
    .registers 3

    .line 122
    invoke-virtual {p0}, Landroid/uwb/LogicalLinkConnectionRequest;->getMaxSduSizeLength()I

    move-result v0

    if-eqz v0, :cond_b

    .line 126
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    and-int/lit8 v0, v0, 0xf

    return v0

    .line 123
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mMaxSduSizeValue is not present"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getSourceAddress()Landroid/uwb/UwbAddress;
    .registers 2

    .line 95
    iget-object v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mSourceAddress:[B

    invoke-static {v0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 274
    iget-object v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mSourceAddress:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mConnectId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mLinkLayerModeSelector:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeLength:I

    .line 275
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 274
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LogicalLinkConnectionRequest{sourceAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mSourceAddress:[B

    .line 281
    invoke-static {v1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", connectId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mConnectId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", linkLayerModeSelector="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mLinkLayerModeSelector:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxSduSizeLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxSduSizeValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 157
    iget-object v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mSourceAddress:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 158
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mConnectId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mLinkLayerModeSelector:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 160
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeLength:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 161
    iget v0, p0, Landroid/uwb/LogicalLinkConnectionRequest;->mMaxSduSizeValue:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 162
    return-void
.end method
