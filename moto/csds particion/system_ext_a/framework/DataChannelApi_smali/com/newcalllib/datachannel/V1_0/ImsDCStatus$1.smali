.class Lcom/newcalllib/datachannel/V1_0/ImsDCStatus$1;
.super Ljava/lang/Object;
.source "ImsDCStatus.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 27
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;->fromInteger(I)Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;

    move-result-object v0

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

    .line 24
    invoke-virtual {p0, p1}, Lcom/newcalllib/datachannel/V1_0/ImsDCStatus$1;->createFromParcel(Landroid/os/Parcel;)Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;
    .registers 3
    .param p1, "size"    # I

    .line 32
    new-array v0, p1, [Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;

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

    .line 24
    invoke-virtual {p0, p1}, Lcom/newcalllib/datachannel/V1_0/ImsDCStatus$1;->newArray(I)[Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;

    move-result-object p1

    return-object p1
.end method
