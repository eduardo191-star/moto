.class public final Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;
.super Ljava/lang/Object;
.source "RuntimePermissionsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/persistence/RuntimePermissionsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PermissionState"
.end annotation


# instance fields
.field private final mFlags:I

.field private final mGranted:Z

.field private final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZI)V
    .registers 4

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    iput-object p1, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mName:Ljava/lang/String;

    .line 171
    iput-boolean p2, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mGranted:Z

    .line 172
    iput p3, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mFlags:I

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

    if-eqz p1, :cond_29

    .line 208
    const-class v2, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_29

    .line 211
    :cond_10
    check-cast p1, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;

    .line 212
    iget-boolean v2, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mGranted:Z

    iget-boolean v3, p1, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mGranted:Z

    if-ne v2, v3, :cond_29

    iget v2, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mFlags:I

    iget v3, p1, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mFlags:I

    if-ne v2, v3, :cond_29

    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mName:Ljava/lang/String;

    .line 214
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    return v0

    :cond_29
    :goto_29
    return v1
.end method

.method public getFlags()I
    .registers 1

    .line 200
    iget p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mFlags:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 182
    iget-object p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 219
    iget-object v0, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mName:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mGranted:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mFlags:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isGranted()Z
    .registers 1

    .line 191
    iget-boolean p0, p0, Lcom/android/permission/persistence/RuntimePermissionsState$PermissionState;->mGranted:Z

    return p0
.end method
