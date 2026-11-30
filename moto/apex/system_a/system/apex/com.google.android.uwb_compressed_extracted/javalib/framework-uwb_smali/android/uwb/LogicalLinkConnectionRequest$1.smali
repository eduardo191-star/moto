.class Landroid/uwb/LogicalLinkConnectionRequest$1;
.super Ljava/lang/Object;
.source "LogicalLinkConnectionRequest.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/LogicalLinkConnectionRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/uwb/LogicalLinkConnectionRequest;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/uwb/LogicalLinkConnectionRequest;
    .registers 7
    .param p1, "in"    # Landroid/os/Parcel;

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    .line 169
    .local v0, "sourceAddress":[B
    if-eqz v0, :cond_2c

    .line 172
    new-instance v1, Landroid/uwb/LogicalLinkConnectionRequest$Builder;

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 174
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 175
    invoke-static {v0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;-><init>(IILandroid/uwb/UwbAddress;)V

    .line 176
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->setMaxSduSizeLength(I)Landroid/uwb/LogicalLinkConnectionRequest$Builder;

    move-result-object v1

    .line 177
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->setMaxSduSizeValue(I)Landroid/uwb/LogicalLinkConnectionRequest$Builder;

    move-result-object v1

    .line 178
    invoke-virtual {v1}, Landroid/uwb/LogicalLinkConnectionRequest$Builder;->build()Landroid/uwb/LogicalLinkConnectionRequest;

    move-result-object v1

    .line 172
    return-object v1

    .line 170
    :cond_2c
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "sourceAddress in parcel is null"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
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

    .line 165
    invoke-virtual {p0, p1}, Landroid/uwb/LogicalLinkConnectionRequest$1;->createFromParcel(Landroid/os/Parcel;)Landroid/uwb/LogicalLinkConnectionRequest;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/uwb/LogicalLinkConnectionRequest;
    .registers 3
    .param p1, "size"    # I

    .line 183
    new-array v0, p1, [Landroid/uwb/LogicalLinkConnectionRequest;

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

    .line 165
    invoke-virtual {p0, p1}, Landroid/uwb/LogicalLinkConnectionRequest$1;->newArray(I)[Landroid/uwb/LogicalLinkConnectionRequest;

    move-result-object p1

    return-object p1
.end method
