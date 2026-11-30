.class public Lcom/android/server/art/OutputArtifacts$PermissionSettings;
.super Ljava/lang/Object;
.source "OutputArtifacts.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/OutputArtifacts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionSettings"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/art/OutputArtifacts$PermissionSettings;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public dirFsPermission:Lcom/android/server/art/FsPermission;

.field public fileFsPermission:Lcom/android/server/art/FsPermission;

.field public seContext:Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 89
    new-instance v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings$1;

    invoke-direct {v0}, Lcom/android/server/art/OutputArtifacts$PermissionSettings$1;-><init>()V

    sput-object v0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 142
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 143
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 135
    iget-object v0, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->dirFsPermission:Lcom/android/server/art/FsPermission;

    invoke-direct {p0, v0}, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 136
    iget-object v1, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->fileFsPermission:Lcom/android/server/art/FsPermission;

    invoke-direct {p0, v1}, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 137
    iget-object v1, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->seContext:Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    invoke-direct {p0, v1}, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 8

    .line 115
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 116
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    .line 118
    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_6f

    .line 119
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_6d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_25

    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1f

    :goto_1a
    add-int/2addr v0, v1

    .line 129
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 127
    :cond_1f
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 120
    :cond_25
    :try_start_25
    sget-object v2, Lcom/android/server/art/FsPermission;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/art/FsPermission;

    iput-object v5, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->dirFsPermission:Lcom/android/server/art/FsPermission;

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_33
    .catchall {:try_start_25 .. :try_end_33} :catchall_6d

    sub-int/2addr v5, v0

    if-lt v5, v1, :cond_40

    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3a

    goto :goto_1a

    .line 127
    :cond_3a
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 122
    :cond_40
    :try_start_40
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/FsPermission;

    iput-object v2, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->fileFsPermission:Lcom/android/server/art/FsPermission;

    .line 123
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_4c
    .catchall {:try_start_40 .. :try_end_4c} :catchall_6d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_59

    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_53

    goto :goto_1a

    .line 127
    :cond_53
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 124
    :cond_59
    :try_start_59
    sget-object v2, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    iput-object v2, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->seContext:Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;
    :try_end_63
    .catchall {:try_start_59 .. :try_end_63} :catchall_6d

    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_67

    goto :goto_1a

    .line 127
    :cond_67
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_6d
    move-exception p0

    goto :goto_77

    .line 118
    :cond_6f
    :try_start_6f
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_77
    .catchall {:try_start_6f .. :try_end_77} :catchall_6d

    :goto_77
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_80

    .line 127
    new-instance p0, Landroid/os/BadParcelableException;

    invoke-direct {p0, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_80
    add-int/2addr v0, v1

    .line 129
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 130
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 104
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 105
    iget-object v1, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->dirFsPermission:Lcom/android/server/art/FsPermission;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 106
    iget-object v1, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->fileFsPermission:Lcom/android/server/art/FsPermission;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 107
    iget-object p0, p0, Lcom/android/server/art/OutputArtifacts$PermissionSettings;->seContext:Lcom/android/server/art/OutputArtifacts$PermissionSettings$SeContext;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 109
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 110
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
