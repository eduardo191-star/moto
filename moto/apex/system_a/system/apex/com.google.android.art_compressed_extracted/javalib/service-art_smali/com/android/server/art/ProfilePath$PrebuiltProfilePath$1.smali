.class Lcom/android/server/art/ProfilePath$PrebuiltProfilePath$1;
.super Ljava/lang/Object;
.source "ProfilePath.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 366
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;
    .registers 2

    .line 369
    new-instance p0, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    invoke-direct {p0}, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;-><init>()V

    .line 370
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 366
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;
    .registers 2

    .line 375
    new-array p0, p1, [Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 366
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath$1;->newArray(I)[Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    move-result-object p0

    return-object p0
.end method
