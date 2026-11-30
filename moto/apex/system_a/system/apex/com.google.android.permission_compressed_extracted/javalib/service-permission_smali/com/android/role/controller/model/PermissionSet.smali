.class public Lcom/android/role/controller/model/PermissionSet;
.super Ljava/lang/Object;
.source "PermissionSet.java"


# instance fields
.field private final mName:Ljava/lang/String;

.field private final mPermissions:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/android/role/controller/model/PermissionSet;->mName:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Lcom/android/role/controller/model/PermissionSet;->mPermissions:Ljava/util/List;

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

    .line 69
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_29

    .line 72
    :cond_12
    check-cast p1, Lcom/android/role/controller/model/PermissionSet;

    .line 73
    iget-object v2, p0, Lcom/android/role/controller/model/PermissionSet;->mName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/controller/model/PermissionSet;->mName:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    iget-object p0, p0, Lcom/android/role/controller/model/PermissionSet;->mPermissions:Ljava/util/List;

    iget-object p1, p1, Lcom/android/role/controller/model/PermissionSet;->mPermissions:Ljava/util/List;

    .line 74
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    return v0

    :cond_29
    :goto_29
    return v1
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/android/role/controller/model/PermissionSet;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getPermissions()Ljava/util/List;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/android/role/controller/model/PermissionSet;->mPermissions:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 79
    iget-object v0, p0, Lcom/android/role/controller/model/PermissionSet;->mName:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/role/controller/model/PermissionSet;->mPermissions:Ljava/util/List;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PermissionSet{mName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/PermissionSet;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mPermissions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/model/PermissionSet;->mPermissions:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
