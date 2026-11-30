.class Lcom/android/server/art/SecureDexMetadataWithCompanionPaths$1;
.super Ljava/lang/Object;
.source "SecureDexMetadataWithCompanionPaths.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;
    .registers 2

    .line 32
    new-instance p0, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    invoke-direct {p0}, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;-><init>()V

    .line 33
    invoke-virtual {p0, p1}, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;
    .registers 2

    .line 38
    new-array p0, p1, [Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths$1;->newArray(I)[Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    move-result-object p0

    return-object p0
.end method
