.class Lcom/android/rkpdapp/RemotelyProvisionedKey$1;
.super Ljava/lang/Object;
.source "RemotelyProvisionedKey.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/rkpdapp/RemotelyProvisionedKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/android/rkpdapp/RemotelyProvisionedKey;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/rkpdapp/RemotelyProvisionedKey;
    .registers 3
    .param p1, "_aidl_source"    # Landroid/os/Parcel;

    .line 33
    new-instance v0, Lcom/android/rkpdapp/RemotelyProvisionedKey;

    invoke-direct {v0}, Lcom/android/rkpdapp/RemotelyProvisionedKey;-><init>()V

    .line 34
    .local v0, "_aidl_out":Lcom/android/rkpdapp/RemotelyProvisionedKey;
    invoke-virtual {v0, p1}, Lcom/android/rkpdapp/RemotelyProvisionedKey;->readFromParcel(Landroid/os/Parcel;)V

    .line 35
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

    .line 30
    invoke-virtual {p0, p1}, Lcom/android/rkpdapp/RemotelyProvisionedKey$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/rkpdapp/RemotelyProvisionedKey;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/android/rkpdapp/RemotelyProvisionedKey;
    .registers 3
    .param p1, "_aidl_size"    # I

    .line 39
    new-array v0, p1, [Lcom/android/rkpdapp/RemotelyProvisionedKey;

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

    .line 30
    invoke-virtual {p0, p1}, Lcom/android/rkpdapp/RemotelyProvisionedKey$1;->newArray(I)[Lcom/android/rkpdapp/RemotelyProvisionedKey;

    move-result-object p1

    return-object p1
.end method
