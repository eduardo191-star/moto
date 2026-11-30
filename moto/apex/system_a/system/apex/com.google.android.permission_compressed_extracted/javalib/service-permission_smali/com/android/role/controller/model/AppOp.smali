.class public Lcom/android/role/controller/model/AppOp;
.super Ljava/lang/Object;
.source "AppOp.java"


# instance fields
.field private final mFeatureFlag:Ljava/util/function/Supplier;

.field private final mMaxTargetSdkVersion:Ljava/lang/Integer;

.field private final mMinSdkVersion:I

.field private final mMode:I

.field private final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/function/Supplier;Ljava/lang/Integer;II)V
    .registers 6

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/android/role/controller/model/AppOp;->mFeatureFlag:Ljava/util/function/Supplier;

    .line 71
    iput-object p3, p0, Lcom/android/role/controller/model/AppOp;->mMaxTargetSdkVersion:Ljava/lang/Integer;

    .line 72
    iput p4, p0, Lcom/android/role/controller/model/AppOp;->mMinSdkVersion:I

    .line 73
    iput p5, p0, Lcom/android/role/controller/model/AppOp;->mMode:I

    return-void
.end method

.method private isAvailableAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 7

    .line 146
    invoke-virtual {p0}, Lcom/android/role/controller/model/AppOp;->isAvailableByFeatureFlagAndSdkVersion()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 149
    :cond_8
    iget-object v0, p0, Lcom/android/role/controller/model/AppOp;->mMaxTargetSdkVersion:Ljava/lang/Integer;

    const/4 v2, 0x1

    if-nez v0, :cond_e

    return v2

    .line 152
    :cond_e
    invoke-static {p1, p2, p3}, Lcom/android/role/controller/util/PackageUtils;->getApplicationInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    if-nez p1, :cond_15

    return v1

    .line 157
    :cond_15
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    iget-object p0, p0, Lcom/android/role/controller/model/AppOp;->mMaxTargetSdkVersion:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-gt p1, p0, :cond_20

    return v2

    :cond_20
    return v1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_3f

    .line 176
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_3f

    .line 179
    :cond_12
    check-cast p1, Lcom/android/role/controller/model/AppOp;

    .line 180
    iget v2, p0, Lcom/android/role/controller/model/AppOp;->mMinSdkVersion:I

    iget v3, p1, Lcom/android/role/controller/model/AppOp;->mMinSdkVersion:I

    if-ne v2, v3, :cond_3f

    iget v2, p0, Lcom/android/role/controller/model/AppOp;->mMode:I

    iget v3, p1, Lcom/android/role/controller/model/AppOp;->mMode:I

    if-ne v2, v3, :cond_3f

    iget-object v2, p0, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    .line 182
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    iget-object v2, p0, Lcom/android/role/controller/model/AppOp;->mFeatureFlag:Ljava/util/function/Supplier;

    iget-object v3, p1, Lcom/android/role/controller/model/AppOp;->mFeatureFlag:Ljava/util/function/Supplier;

    .line 183
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    iget-object p0, p0, Lcom/android/role/controller/model/AppOp;->mMaxTargetSdkVersion:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/android/role/controller/model/AppOp;->mMaxTargetSdkVersion:Ljava/lang/Integer;

    .line 184
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3f

    return v0

    :cond_3f
    :goto_3f
    return v1
.end method

.method public grantAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 110
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/controller/model/AppOp;->isAvailableAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 113
    :cond_8
    iget-object v0, p0, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    iget p0, p0, Lcom/android/role/controller/model/AppOp;->mMode:I

    invoke-static {p1, v0, p0, p2, p3}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 189
    iget-object v0, p0, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/role/controller/model/AppOp;->mFeatureFlag:Ljava/util/function/Supplier;

    iget-object v2, p0, Lcom/android/role/controller/model/AppOp;->mMaxTargetSdkVersion:Ljava/lang/Integer;

    iget v3, p0, Lcom/android/role/controller/model/AppOp;->mMinSdkVersion:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget p0, p0, Lcom/android/role/controller/model/AppOp;->mMode:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isAvailableByFeatureFlagAndSdkVersion()Z
    .registers 3

    .line 136
    iget-object v0, p0, Lcom/android/role/controller/model/AppOp;->mFeatureFlag:Ljava/util/function/Supplier;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 139
    :cond_12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget p0, p0, Lcom/android/role/controller/model/AppOp;->mMinSdkVersion:I

    if-ge v0, p0, :cond_24

    const/16 v0, 0x24

    if-ne p0, v0, :cond_23

    .line 141
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_23

    goto :goto_24

    :cond_23
    return v1

    :cond_24
    :goto_24
    const/4 p0, 0x1

    return p0
.end method

.method public revokeAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 127
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/controller/model/AppOp;->isAvailableAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 130
    :cond_8
    iget-object v0, p0, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/role/controller/model/Permissions;->getDefaultAppOpMode(Ljava/lang/String;)I

    move-result v0

    .line 131
    iget-object p0, p0, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    invoke-static {p1, p0, v0, p2, p3}, Lcom/android/role/controller/model/Permissions;->setAppOpUidModeAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppOp{mName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/AppOp;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mFeatureFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/AppOp;->mFeatureFlag:Ljava/util/function/Supplier;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxTargetSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/role/controller/model/AppOp;->mMaxTargetSdkVersion:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mMinSdkVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/role/controller/model/AppOp;->mMinSdkVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/role/controller/model/AppOp;->mMode:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
