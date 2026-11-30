.class Lcom/newcalllib/datachannel/V1_0/DcResponse$1;
.super Ljava/lang/Object;
.source "DcResponse.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/datachannel/V1_0/DcResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/newcalllib/datachannel/V1_0/DcResponse;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/newcalllib/datachannel/V1_0/DcResponse;
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 60
    new-instance v0, Lcom/newcalllib/datachannel/V1_0/DcResponse;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/newcalllib/datachannel/V1_0/DcResponse;-><init>(Landroid/os/Parcel;Lcom/newcalllib/datachannel/V1_0/DcResponse-IA;)V

    return-object v0
.end method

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

    .line 57
    invoke-virtual {p0, p1}, Lcom/newcalllib/datachannel/V1_0/DcResponse$1;->createFromParcel(Landroid/os/Parcel;)Lcom/newcalllib/datachannel/V1_0/DcResponse;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/newcalllib/datachannel/V1_0/DcResponse;
    .registers 3
    .param p1, "size"    # I

    .line 65
    new-array v0, p1, [Lcom/newcalllib/datachannel/V1_0/DcResponse;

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

    .line 57
    invoke-virtual {p0, p1}, Lcom/newcalllib/datachannel/V1_0/DcResponse$1;->newArray(I)[Lcom/newcalllib/datachannel/V1_0/DcResponse;

    move-result-object p1

    return-object p1
.end method
