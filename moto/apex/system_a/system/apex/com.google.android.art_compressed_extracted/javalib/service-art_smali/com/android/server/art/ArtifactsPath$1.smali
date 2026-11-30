.class Lcom/android/server/art/ArtifactsPath$1;
.super Ljava/lang/Object;
.source "ArtifactsPath.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtifactsPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ArtifactsPath;
    .registers 2

    .line 31
    new-instance p0, Lcom/android/server/art/ArtifactsPath;

    invoke-direct {p0}, Lcom/android/server/art/ArtifactsPath;-><init>()V

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/server/art/ArtifactsPath;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 28
    invoke-virtual {p0, p1}, Lcom/android/server/art/ArtifactsPath$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/art/ArtifactsPath;
    .registers 2

    .line 37
    new-array p0, p1, [Lcom/android/server/art/ArtifactsPath;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 28
    invoke-virtual {p0, p1}, Lcom/android/server/art/ArtifactsPath$1;->newArray(I)[Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    return-object p0
.end method
