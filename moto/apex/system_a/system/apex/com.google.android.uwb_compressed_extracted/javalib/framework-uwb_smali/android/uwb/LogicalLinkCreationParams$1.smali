.class Landroid/uwb/LogicalLinkCreationParams$1;
.super Ljava/lang/Object;
.source "LogicalLinkCreationParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/LogicalLinkCreationParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/uwb/LogicalLinkCreationParams;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/uwb/LogicalLinkCreationParams;
    .registers 9
    .param p1, "in"    # Landroid/os/Parcel;

    .line 366
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 367
    .local v0, "linkLayerModeSelector":I
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    invoke-static {v1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v1

    .line 368
    .local v1, "destAddr":Landroid/uwb/UwbAddress;
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 369
    .local v2, "logicalLinkClassLen":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 371
    .local v3, "packedMaxSduSize":I
    and-int/lit8 v4, v3, 0xf

    .line 372
    .local v4, "txSduSize":I
    shr-int/lit8 v5, v3, 0x4

    and-int/lit8 v5, v5, 0xf

    .line 374
    .local v5, "rxSduSize":I
    new-instance v6, Landroid/uwb/LogicalLinkCreationParams$Builder;

    invoke-direct {v6, v0, v1}, Landroid/uwb/LogicalLinkCreationParams$Builder;-><init>(ILandroid/uwb/UwbAddress;)V

    .line 375
    invoke-virtual {v6, v2}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setLogicalLinkClassLength(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object v6

    .line 376
    invoke-virtual {v6, v4}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setMaxSduTransmitSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object v6

    .line 377
    invoke-virtual {v6, v5}, Landroid/uwb/LogicalLinkCreationParams$Builder;->setMaxSduReceiveSize(I)Landroid/uwb/LogicalLinkCreationParams$Builder;

    move-result-object v6

    .line 378
    invoke-virtual {v6}, Landroid/uwb/LogicalLinkCreationParams$Builder;->build()Landroid/uwb/LogicalLinkCreationParams;

    move-result-object v6

    .line 374
    return-object v6
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 363
    invoke-virtual {p0, p1}, Landroid/uwb/LogicalLinkCreationParams$1;->createFromParcel(Landroid/os/Parcel;)Landroid/uwb/LogicalLinkCreationParams;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/uwb/LogicalLinkCreationParams;
    .registers 3
    .param p1, "size"    # I

    .line 383
    new-array v0, p1, [Landroid/uwb/LogicalLinkCreationParams;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 363
    invoke-virtual {p0, p1}, Landroid/uwb/LogicalLinkCreationParams$1;->newArray(I)[Landroid/uwb/LogicalLinkCreationParams;

    move-result-object p1

    return-object p1
.end method
