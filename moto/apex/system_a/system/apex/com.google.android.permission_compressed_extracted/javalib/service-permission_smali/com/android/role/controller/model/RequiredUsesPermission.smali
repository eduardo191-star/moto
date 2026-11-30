.class public Lcom/android/role/controller/model/RequiredUsesPermission;
.super Lcom/android/role/controller/model/Requirement;
.source "RequiredUsesPermission.java"


# instance fields
.field private final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/function/Supplier;I)V
    .registers 4

    .line 44
    invoke-direct {p0, p2, p3}, Lcom/android/role/controller/model/Requirement;-><init>(Ljava/util/function/Supplier;I)V

    .line 46
    iput-object p1, p0, Lcom/android/role/controller/model/RequiredUsesPermission;->mName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 v0, 0x0

    if-eqz p1, :cond_24

    .line 72
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_12

    goto :goto_24

    .line 75
    :cond_12
    invoke-super {p0, p1}, Lcom/android/role/controller/model/Requirement;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    return v0

    .line 78
    :cond_19
    check-cast p1, Lcom/android/role/controller/model/RequiredUsesPermission;

    .line 79
    iget-object p0, p0, Lcom/android/role/controller/model/RequiredUsesPermission;->mName:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/role/controller/model/RequiredUsesPermission;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_24
    :goto_24
    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 84
    invoke-super {p0}, Lcom/android/role/controller/model/Requirement;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/role/controller/model/RequiredUsesPermission;->mName:Ljava/lang/String;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isQualifiedAsUser(Landroid/content/pm/PackageInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 57
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    iget-object p0, p0, Lcom/android/role/controller/model/RequiredUsesPermission;->mName:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/android/role/controller/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RequiredUsesPermission{mName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/RequiredUsesPermission;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    invoke-super {p0}, Lcom/android/role/controller/model/Requirement;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
