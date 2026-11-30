.class Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext$1;
.super Ljava/lang/Object;
.source "OutputArtifacts.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;
    .registers 2

    .line 157
    new-instance p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    invoke-direct {p0}, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;-><init>()V

    .line 158
    invoke-virtual {p0, p1}, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 154
    invoke-virtual {p0, p1}, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;
    .registers 2

    .line 163
    new-array p0, p1, [Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 154
    invoke-virtual {p0, p1}, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext$1;->newArray(I)[Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    move-result-object p0

    return-object p0
.end method
