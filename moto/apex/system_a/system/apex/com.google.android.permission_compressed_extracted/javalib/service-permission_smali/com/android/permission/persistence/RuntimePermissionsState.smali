.class public final Lcom/android/permission/persistence/RuntimePermissionsState;
.super Ljava/lang/Object;
.source "RuntimePermissionsState.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;
    }
.end annotation


# static fields
.field public static final NO_VERSION:I = -0x1


# instance fields
.field private final mFingerprint:Ljava/lang/String;

.field private final mPackagePermissions:Ljava/util/Map;

.field private final mSharedUserPermissions:Ljava/util/Map;

.field private final mVersion:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;",
            ">;>;)V"
        }
    .end annotation

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput p1, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mVersion:I

    .line 77
    iput-object p2, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mFingerprint:Ljava/lang/String;

    .line 78
    iput-object p3, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mPackagePermissions:Ljava/util/Map;

    .line 79
    iput-object p4, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mSharedUserPermissions:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_37

    .line 126
    const-class v2, Lcom/android/permission/persistence/RuntimePermissionsState;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_37

    .line 129
    :cond_10
    check-cast p1, Lcom/android/permission/persistence/RuntimePermissionsState;

    .line 130
    iget v2, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mVersion:I

    iget v3, p1, Lcom/android/permission/persistence/RuntimePermissionsState;->mVersion:I

    if-ne v2, v3, :cond_37

    iget-object v2, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mFingerprint:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/permission/persistence/RuntimePermissionsState;->mFingerprint:Ljava/lang/String;

    .line 131
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    iget-object v2, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mPackagePermissions:Ljava/util/Map;

    iget-object v3, p1, Lcom/android/permission/persistence/RuntimePermissionsState;->mPackagePermissions:Ljava/util/Map;

    .line 132
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mSharedUserPermissions:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/permission/persistence/RuntimePermissionsState;->mSharedUserPermissions:Ljava/util/Map;

    .line 133
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    return v0

    :cond_37
    :goto_37
    return v1
.end method

.method public getFingerprint()Ljava/lang/String;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mFingerprint:Ljava/lang/String;

    return-object p0
.end method

.method public getPackagePermissions()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;",
            ">;>;"
        }
    .end annotation

    .line 108
    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mPackagePermissions:Ljava/util/Map;

    return-object p0
.end method

.method public getSharedUserPermissions()Ljava/util/Map;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;",
            ">;>;"
        }
    .end annotation

    .line 118
    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mSharedUserPermissions:Ljava/util/Map;

    return-object p0
.end method

.method public getVersion()I
    .registers 1

    .line 88
    iget p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mVersion:I

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 138
    iget v0, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mVersion:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mFingerprint:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mPackagePermissions:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState;->mSharedUserPermissions:Ljava/util/Map;

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
