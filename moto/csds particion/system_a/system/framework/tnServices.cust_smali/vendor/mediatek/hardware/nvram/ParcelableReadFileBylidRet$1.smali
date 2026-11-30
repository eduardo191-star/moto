.class Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet$1;
.super Ljava/lang/Object;
.source "ParcelableReadFileBylidRet.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 13
    invoke-virtual {p0, p1}, Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet$1;->createFromParcel(Landroid/os/Parcel;)Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;
    .registers 3
    .param p1, "_aidl_source"    # Landroid/os/Parcel;

    .line 16
    new-instance v0, Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;

    invoke-direct {v0}, Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;-><init>()V

    .line 17
    .local v0, "_aidl_out":Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;
    invoke-virtual {v0, p1}, Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;->readFromParcel(Landroid/os/Parcel;)V

    .line 18
    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 13
    invoke-virtual {p0, p1}, Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet$1;->newArray(I)[Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;
    .registers 3
    .param p1, "_aidl_size"    # I

    .line 22
    new-array v0, p1, [Lvendor/mediatek/hardware/nvram/ParcelableReadFileBylidRet;

    return-object v0
.end method
