.class Landroid/uwb/LogicalLinkConnectionParams$1;
.super Ljava/lang/Object;
.source "LogicalLinkConnectionParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/LogicalLinkConnectionParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/uwb/LogicalLinkConnectionParams;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/uwb/LogicalLinkConnectionParams;
    .registers 5
    .param p1, "in"    # Landroid/os/Parcel;

    .line 316
    new-instance v0, Landroid/uwb/LogicalLinkConnectionParams$Builder;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/uwb/LogicalLinkConnectionParams$Builder;-><init>(II)V

    .line 317
    .local v0, "builder":Landroid/uwb/LogicalLinkConnectionParams$Builder;
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setMaxLinkLayerSduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 318
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setMaxLinkLayerPduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 319
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setTransmitWindowSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 320
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setReceiveWindowSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 321
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setRepeatCountMax(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 322
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setLinkTimeout(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 323
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setDestinationPort(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 324
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setSourcePort(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 325
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->setMaxTransceiveSduSize(I)Landroid/uwb/LogicalLinkConnectionParams$Builder;

    .line 326
    invoke-virtual {v0}, Landroid/uwb/LogicalLinkConnectionParams$Builder;->build()Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object v1

    return-object v1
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

    .line 313
    invoke-virtual {p0, p1}, Landroid/uwb/LogicalLinkConnectionParams$1;->createFromParcel(Landroid/os/Parcel;)Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/uwb/LogicalLinkConnectionParams;
    .registers 3
    .param p1, "size"    # I

    .line 331
    new-array v0, p1, [Landroid/uwb/LogicalLinkConnectionParams;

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

    .line 313
    invoke-virtual {p0, p1}, Landroid/uwb/LogicalLinkConnectionParams$1;->newArray(I)[Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object p1

    return-object p1
.end method
