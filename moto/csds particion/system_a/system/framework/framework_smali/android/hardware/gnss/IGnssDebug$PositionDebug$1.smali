.class Landroid/hardware/gnss/IGnssDebug$PositionDebug$1;
.super Ljava/lang/Object;
.source "IGnssDebug.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/hardware/gnss/IGnssDebug$PositionDebug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/hardware/gnss/IGnssDebug$PositionDebug;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/hardware/gnss/IGnssDebug$PositionDebug;
    .registers 3
    .param p1, "_aidl_source"    # Landroid/os/Parcel;

    .line 300
    new-instance v0, Landroid/hardware/gnss/IGnssDebug$PositionDebug;

    invoke-direct {v0}, Landroid/hardware/gnss/IGnssDebug$PositionDebug;-><init>()V

    .line 301
    .local v0, "_aidl_out":Landroid/hardware/gnss/IGnssDebug$PositionDebug;
    invoke-virtual {v0, p1}, Landroid/hardware/gnss/IGnssDebug$PositionDebug;->readFromParcel(Landroid/os/Parcel;)V

    .line 302
    return-object v0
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

    .line 297
    invoke-virtual {p0, p1}, Landroid/hardware/gnss/IGnssDebug$PositionDebug$1;->createFromParcel(Landroid/os/Parcel;)Landroid/hardware/gnss/IGnssDebug$PositionDebug;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/hardware/gnss/IGnssDebug$PositionDebug;
    .registers 3
    .param p1, "_aidl_size"    # I

    .line 306
    new-array v0, p1, [Landroid/hardware/gnss/IGnssDebug$PositionDebug;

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

    .line 297
    invoke-virtual {p0, p1}, Landroid/hardware/gnss/IGnssDebug$PositionDebug$1;->newArray(I)[Landroid/hardware/gnss/IGnssDebug$PositionDebug;

    move-result-object p1

    return-object p1
.end method
