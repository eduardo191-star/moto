.class public Lcom/android/server/art/OutputSecureDexMetadataCompanion;
.super Ljava/lang/Object;
.source "OutputSecureDexMetadataCompanion.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/art/OutputSecureDexMetadataCompanion;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public permissionSettings:Lcom/android/server/art/OutputArtifacts$PermissionSettings;

.field public sdcPath:Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    new-instance v0, Lcom/android/server/art/OutputSecureDexMetadataCompanion$1;

    invoke-direct {v0}, Lcom/android/server/art/OutputSecureDexMetadataCompanion$1;-><init>()V

    sput-object v0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 70
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 71
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->sdcPath:Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    invoke-direct {p0, v0}, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 65
    iget-object v1, p0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->permissionSettings:Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    invoke-direct {p0, v1}, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 7

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    .line 49
    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_56

    .line 50
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_54

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_25

    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1f

    :goto_1a
    add-int/2addr v0, v1

    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 56
    :cond_1f
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 51
    :cond_25
    :try_start_25
    sget-object v2, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    iput-object v2, p0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->sdcPath:Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_33
    .catchall {:try_start_25 .. :try_end_33} :catchall_54

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_40

    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3a

    goto :goto_1a

    .line 56
    :cond_3a
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 53
    :cond_40
    :try_start_40
    sget-object v2, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    iput-object v2, p0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->permissionSettings:Lcom/android/server/art/OutputArtifacts$PermissionSettings;
    :try_end_4a
    .catchall {:try_start_40 .. :try_end_4a} :catchall_54

    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_4e

    goto :goto_1a

    .line 56
    :cond_4e
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_54
    move-exception p0

    goto :goto_5e

    .line 49
    :cond_56
    :try_start_56
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5e
    .catchall {:try_start_56 .. :try_end_5e} :catchall_54

    :goto_5e
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_67

    .line 56
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_67
    add-int/2addr v0, v1

    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 59
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 35
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 37
    iget-object v1, p0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->sdcPath:Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 38
    iget-object p0, p0, Lcom/android/server/art/OutputSecureDexMetadataCompanion;->permissionSettings:Lcom/android/server/art/OutputArtifacts$PermissionSettings;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 40
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 41
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
