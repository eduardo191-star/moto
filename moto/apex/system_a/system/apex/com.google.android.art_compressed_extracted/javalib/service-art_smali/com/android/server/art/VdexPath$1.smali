.class Lcom/android/server/art/VdexPath$1;
.super Ljava/lang/Object;
.source "VdexPath.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/VdexPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/VdexPath;
    .registers 3

    .line 60
    new-instance p0, Lcom/android/server/art/VdexPath;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/art/VdexPath;-><init>(Landroid/os/Parcel;Lcom/android/server/art/VdexPath-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 57
    invoke-virtual {p0, p1}, Lcom/android/server/art/VdexPath$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/VdexPath;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/art/VdexPath;
    .registers 2

    .line 64
    new-array p0, p1, [Lcom/android/server/art/VdexPath;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 57
    invoke-virtual {p0, p1}, Lcom/android/server/art/VdexPath$1;->newArray(I)[Lcom/android/server/art/VdexPath;

    move-result-object p0

    return-object p0
.end method
