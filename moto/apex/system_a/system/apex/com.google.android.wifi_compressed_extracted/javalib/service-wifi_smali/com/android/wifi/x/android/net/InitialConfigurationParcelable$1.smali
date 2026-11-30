.class Lcom/android/wifi/x/android/net/InitialConfigurationParcelable$1;
.super Ljava/lang/Object;
.source "InitialConfigurationParcelable.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;
    .registers 2

    .line 19
    new-instance p0, Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;-><init>()V

    .line 20
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 16
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/InitialConfigurationParcelable$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;
    .registers 2

    .line 25
    new-array p0, p1, [Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 16
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/InitialConfigurationParcelable$1;->newArray(I)[Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;

    move-result-object p0

    return-object p0
.end method
