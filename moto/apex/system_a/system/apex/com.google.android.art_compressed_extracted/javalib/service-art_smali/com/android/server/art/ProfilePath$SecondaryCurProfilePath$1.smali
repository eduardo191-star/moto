.class Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath$1;
.super Ljava/lang/Object;
.source "ProfilePath.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 534
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;
    .registers 2

    .line 537
    new-instance p0, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    invoke-direct {p0}, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;-><init>()V

    .line 538
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 534
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;
    .registers 2

    .line 543
    new-array p0, p1, [Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 534
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath$1;->newArray(I)[Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    move-result-object p0

    return-object p0
.end method
