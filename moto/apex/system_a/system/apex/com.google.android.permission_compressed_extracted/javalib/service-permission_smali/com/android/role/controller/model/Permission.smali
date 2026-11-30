.class public Lcom/android/role/controller/model/Permission;
.super Ljava/lang/Object;
.source "Permission.java"


# instance fields
.field private final mFeatureFlag:Ljava/util/function/Supplier;

.field private final mMinSdkVersion:I

.field private final mName:Ljava/lang/String;

.field private final mOptionalMinSdkVersion:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/function/Supplier;II)V
    .registers 5

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    .line 64
    iput-object p2, p0, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    .line 65
    iput p3, p0, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    .line 66
    iput p4, p0, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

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

    if-eqz p1, :cond_35

    .line 155
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_35

    .line 158
    :cond_12
    check-cast p1, Lcom/android/role/controller/model/Permission;

    .line 159
    iget v2, p0, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    iget v3, p1, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    if-ne v2, v3, :cond_35

    iget v2, p0, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

    iget v3, p1, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

    if-ne v2, v3, :cond_35

    iget-object v2, p0, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    .line 161
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    iget-object p0, p0, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    iget-object p1, p1, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    .line 162
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v0

    :cond_35
    :goto_35
    return v1
.end method

.method public getFeatureFlag()Ljava/util/function/Supplier;
    .registers 1

    .line 76
    iget-object p0, p0, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    return-object p0
.end method

.method public getMinSdkVersion()I
    .registers 1

    .line 80
    iget p0, p0, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getOptionalMinSdkVersion()I
    .registers 1

    .line 84
    iget p0, p0, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 167
    iget-object v0, p0, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    iget v2, p0, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isAvailableAsUser(Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 8

    .line 96
    iget-object v0, p0, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 99
    :cond_12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget v2, p0, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    const/4 v3, 0x1

    if-ge v0, v2, :cond_52

    const/16 v4, 0x24

    if-ne v2, v4, :cond_24

    .line 101
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v2

    if-eqz v2, :cond_24

    goto :goto_52

    .line 104
    :cond_24
    iget v2, p0, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

    if-lt v0, v2, :cond_51

    .line 105
    invoke-static {p2, p1}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p1

    .line 106
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 109
    :try_start_30
    iget-object p0, p0, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Landroid/content/pm/PackageManager;->getPermissionInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionInfo;

    move-result-object p0
    :try_end_36
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_30 .. :try_end_36} :catch_51

    .line 113
    invoke-virtual {p0}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result p1

    if-eq p1, v3, :cond_50

    .line 114
    invoke-virtual {p0}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result p1

    const/high16 p2, 0x4000000

    and-int/2addr p1, p2

    if-eq p1, p2, :cond_50

    .line 116
    invoke-virtual {p0}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result p0

    const/16 p1, 0x40

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_4f

    goto :goto_50

    :cond_4f
    return v1

    :cond_50
    :goto_50
    return v3

    :catch_51
    :cond_51
    return v1

    :cond_52
    :goto_52
    return v3
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Permission{mName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mFeatureFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMinSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mOptionalMinSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public withFeatureFlagAndSdkVersions(Ljava/util/function/Supplier;II)Lcom/android/role/controller/model/Permission;
    .registers 5

    .line 133
    iget-object v0, p0, Lcom/android/role/controller/model/Permission;->mFeatureFlag:Ljava/util/function/Supplier;

    if-ne v0, p1, :cond_d

    iget v0, p0, Lcom/android/role/controller/model/Permission;->mMinSdkVersion:I

    if-ne v0, p2, :cond_d

    iget v0, p0, Lcom/android/role/controller/model/Permission;->mOptionalMinSdkVersion:I

    if-ne v0, p3, :cond_d

    return-object p0

    .line 137
    :cond_d
    new-instance v0, Lcom/android/role/controller/model/Permission;

    iget-object p0, p0, Lcom/android/role/controller/model/Permission;->mName:Ljava/lang/String;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/role/controller/model/Permission;-><init>(Ljava/lang/String;Ljava/util/function/Supplier;II)V

    return-object v0
.end method
