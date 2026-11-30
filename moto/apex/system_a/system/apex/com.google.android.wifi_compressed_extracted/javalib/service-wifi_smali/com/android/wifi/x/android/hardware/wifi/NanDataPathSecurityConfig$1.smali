.class Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig$1;
.super Ljava/lang/Object;
.source "NanDataPathSecurityConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;
    .registers 2

    .line 91
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;-><init>()V

    .line 92
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 88
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;
    .registers 2

    .line 97
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 88
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathSecurityConfig;

    move-result-object p0

    return-object p0
.end method
