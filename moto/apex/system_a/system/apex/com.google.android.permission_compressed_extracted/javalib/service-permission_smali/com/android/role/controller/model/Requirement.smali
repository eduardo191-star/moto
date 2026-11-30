.class public abstract Lcom/android/role/controller/model/Requirement;
.super Ljava/lang/Object;
.source "Requirement.java"


# instance fields
.field private final mFeatureFlag:Ljava/util/function/Supplier;

.field private final mMinTargetSdkVersion:I


# direct methods
.method public constructor <init>(Ljava/util/function/Supplier;I)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/android/role/controller/model/Requirement;->mFeatureFlag:Ljava/util/function/Supplier;

    .line 51
    iput p2, p0, Lcom/android/role/controller/model/Requirement;->mMinTargetSdkVersion:I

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

    if-eqz p1, :cond_25

    .line 114
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_25

    .line 117
    :cond_12
    check-cast p1, Lcom/android/role/controller/model/Requirement;

    .line 118
    iget v2, p0, Lcom/android/role/controller/model/Requirement;->mMinTargetSdkVersion:I

    iget v3, p1, Lcom/android/role/controller/model/Requirement;->mMinTargetSdkVersion:I

    if-ne v2, v3, :cond_25

    iget-object p0, p0, Lcom/android/role/controller/model/Requirement;->mFeatureFlag:Ljava/util/function/Supplier;

    iget-object p1, p1, Lcom/android/role/controller/model/Requirement;->mFeatureFlag:Ljava/util/function/Supplier;

    .line 119
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_25

    return v0

    :cond_25
    :goto_25
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 124
    iget-object v0, p0, Lcom/android/role/controller/model/Requirement;->mFeatureFlag:Ljava/util/function/Supplier;

    iget p0, p0, Lcom/android/role/controller/model/Requirement;->mMinTargetSdkVersion:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isAvailable()Z
    .registers 3

    .line 69
    iget-object v0, p0, Lcom/android/role/controller/model/Requirement;->mFeatureFlag:Ljava/util/function/Supplier;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 72
    :cond_12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget p0, p0, Lcom/android/role/controller/model/Requirement;->mMinTargetSdkVersion:I

    if-ge v0, p0, :cond_19

    return v1

    :cond_19
    const/4 p0, 0x1

    return p0
.end method

.method public abstract isQualifiedAsUser(Landroid/content/pm/PackageInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
.end method

.method public isRequired(Landroid/content/pm/ApplicationInfo;)Z
    .registers 3

    .line 86
    invoke-virtual {p0}, Lcom/android/role/controller/model/Requirement;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_e

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    iget p0, p0, Lcom/android/role/controller/model/Requirement;->mMinTargetSdkVersion:I

    if-lt p1, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Requirement{mFeatureFlag="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/Requirement;->mFeatureFlag:Ljava/util/function/Supplier;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMinTargetSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/role/controller/model/Requirement;->mMinTargetSdkVersion:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
