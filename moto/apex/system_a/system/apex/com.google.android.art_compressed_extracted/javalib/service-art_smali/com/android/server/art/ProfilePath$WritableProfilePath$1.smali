.class Lcom/android/server/art/ProfilePath$WritableProfilePath$1;
.super Ljava/lang/Object;
.source "ProfilePath.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ProfilePath$WritableProfilePath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 635
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ProfilePath$WritableProfilePath;
    .registers 3

    .line 638
    new-instance p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;-><init>(Landroid/os/Parcel;Lcom/android/server/art/ProfilePath-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 635
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ProfilePath$WritableProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/art/ProfilePath$WritableProfilePath;
    .registers 2

    .line 642
    new-array p0, p1, [Lcom/android/server/art/ProfilePath$WritableProfilePath;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 635
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath$1;->newArray(I)[Lcom/android/server/art/ProfilePath$WritableProfilePath;

    move-result-object p0

    return-object p0
.end method
