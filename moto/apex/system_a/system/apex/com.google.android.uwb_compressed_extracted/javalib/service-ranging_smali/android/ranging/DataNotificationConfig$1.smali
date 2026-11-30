.class Landroid/ranging/DataNotificationConfig$1;
.super Ljava/lang/Object;
.source "DataNotificationConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DataNotificationConfig;
    .registers 3

    .line 55
    new-instance p0, Landroid/ranging/DataNotificationConfig;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/DataNotificationConfig;-><init>(Landroid/os/Parcel;Landroid/ranging/DataNotificationConfig-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 52
    invoke-virtual {p0, p1}, Landroid/ranging/DataNotificationConfig$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DataNotificationConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/DataNotificationConfig;
    .registers 2

    .line 60
    new-array p0, p1, [Landroid/ranging/DataNotificationConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 52
    invoke-virtual {p0, p1}, Landroid/ranging/DataNotificationConfig$1;->newArray(I)[Landroid/ranging/DataNotificationConfig;

    move-result-object p0

    return-object p0
.end method
