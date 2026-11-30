.class public Lcom/android/server/pm/ProtectedPackages;
.super Ljava/lang/Object;
.source "ProtectedPackages.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mDeviceOwnerPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private mDeviceOwnerUserId:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private final mDeviceProvisioningPackage:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private mMotoDPM:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

.field private final mMotoDeviceProvisioningPackages:Ljava/util/List;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mOwnerProtectedPackages:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mProfileOwnerPackages:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mOwnerProtectedPackages:Landroid/util/SparseArray;

    .line 85
    iput-object p1, p0, Lcom/android/server/pm/ProtectedPackages;->mContext:Landroid/content/Context;

    .line 87
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x104024f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceProvisioningPackage:Ljava/lang/String;

    .line 90
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 91
    const v1, 0x107009a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mMotoDeviceProvisioningPackages:Ljava/util/List;

    .line 93
    return-void
.end method

.method private getMotoDPM()Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    .registers 3

    .line 224
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mMotoDPM:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    if-nez v0, :cond_11

    .line 225
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mContext:Landroid/content/Context;

    .line 226
    const-string/jumbo v1, "mot_device_policy"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mMotoDPM:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 228
    :cond_11
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mMotoDPM:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    return-object v0
.end method

.method private declared-synchronized hasDeviceOwnerOrProfileOwner(ILjava/lang/String;)Z
    .registers 6
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    monitor-enter p0

    .line 119
    const/4 v0, 0x0

    if-nez p2, :cond_6

    .line 120
    monitor-exit p0

    return v0

    .line 122
    :cond_6
    :try_start_6
    iget-object v1, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceOwnerPackage:Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    .line 123
    iget v1, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceOwnerUserId:I

    if-ne v1, p1, :cond_1b

    iget-object v1, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceOwnerPackage:Ljava/lang/String;

    .line 124
    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_15
    .catchall {:try_start_6 .. :try_end_15} :catchall_19

    if-eqz v1, :cond_1b

    .line 125
    monitor-exit p0

    return v2

    .line 118
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :catchall_19
    move-exception p1

    goto :goto_2f

    .line 128
    .restart local p1    # "userId":I
    .restart local p2    # "packageName":Ljava/lang/String;
    :cond_1b
    :try_start_1b
    iget-object v1, p0, Lcom/android/server/pm/ProtectedPackages;->mProfileOwnerPackages:Landroid/util/SparseArray;

    if-eqz v1, :cond_2d

    .line 129
    iget-object v1, p0, Lcom/android/server/pm/ProtectedPackages;->mProfileOwnerPackages:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_29
    .catchall {:try_start_1b .. :try_end_29} :catchall_19

    if-eqz v1, :cond_2d

    .line 130
    monitor-exit p0

    return v2

    .line 133
    :cond_2d
    monitor-exit p0

    return v0

    .line 118
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :goto_2f
    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized hasProtectedPackages(I)Z
    .registers 3
    .param p1, "userId"    # I

    monitor-enter p0

    .line 194
    :try_start_1
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mOwnerProtectedPackages:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_e

    if-ltz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    :catchall_e
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private isMotoDPMProtectedPackage(Ljava/lang/String;I)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 219
    invoke-direct {p0}, Lcom/android/server/pm/ProtectedPackages;->getMotoDPM()Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    move-result-object v0

    .line 220
    .local v0, "motoDPM":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    if-nez v0, :cond_8

    const/4 v1, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {v0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->isProtectedPackage(Ljava/lang/String;I)Z

    move-result v1

    :goto_c
    return v1
.end method

.method private declared-synchronized isOwnerProtectedPackage(ILjava/lang/String;)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    monitor-enter p0

    .line 182
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/pm/ProtectedPackages;->hasProtectedPackages(I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 183
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->isPackageProtectedForUser(ILjava/lang/String;)Z

    move-result v0

    goto :goto_13

    .line 181
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :catchall_c
    move-exception p1

    goto :goto_15

    .line 184
    .restart local p1    # "userId":I
    .restart local p2    # "packageName":Ljava/lang/String;
    :cond_e
    const/4 v0, -0x1

    invoke-direct {p0, v0, p2}, Lcom/android/server/pm/ProtectedPackages;->isPackageProtectedForUser(ILjava/lang/String;)Z

    move-result v0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_c

    .line 182
    :goto_13
    monitor-exit p0

    return v0

    .line 181
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :goto_15
    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized isPackageProtectedForUser(ILjava/lang/String;)Z
    .registers 5
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    monitor-enter p0

    .line 189
    :try_start_1
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mOwnerProtectedPackages:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    .line 190
    .local v0, "userIdx":I
    if-ltz v0, :cond_1b

    iget-object v1, p0, Lcom/android/server/pm/ProtectedPackages;->mOwnerProtectedPackages:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_19

    if-eqz v1, :cond_1b

    const/4 v1, 0x1

    goto :goto_1c

    .line 188
    .end local v0    # "userIdx":I
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :catchall_19
    move-exception p1

    goto :goto_1e

    .line 190
    .restart local v0    # "userIdx":I
    .restart local p1    # "userId":I
    .restart local p2    # "packageName":Ljava/lang/String;
    :cond_1b
    const/4 v1, 0x0

    :goto_1c
    monitor-exit p0

    return v1

    .line 188
    .end local v0    # "userIdx":I
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :goto_1e
    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized isProtectedPackage(ILjava/lang/String;)Z
    .registers 6
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    monitor-enter p0

    .line 154
    :try_start_1
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_6488_PAKS:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_33

    .line 155
    if-eqz p2, :cond_30

    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceProvisioningPackage:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mMotoDeviceProvisioningPackages:Ljava/util/List;

    .line 156
    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 157
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->isOwnerProtectedPackage(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 158
    invoke-direct {p0, p2, p1}, Lcom/android/server/pm/ProtectedPackages;->isMotoDPMProtectedPackage(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 161
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->isVaultPackageInVaultContext(ILjava/lang/String;)Z

    move-result v0
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2c

    if-eqz v0, :cond_30

    goto :goto_2e

    .line 153
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :catchall_2c
    move-exception p1

    goto :goto_54

    .line 161
    .restart local p1    # "userId":I
    .restart local p2    # "packageName":Ljava/lang/String;
    :cond_2e
    :goto_2e
    move v1, v2

    goto :goto_31

    :cond_30
    nop

    .line 155
    :goto_31
    monitor-exit p0

    return v1

    .line 166
    .restart local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    :cond_33
    if-eqz p2, :cond_51

    :try_start_35
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceProvisioningPackage:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    .line 167
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->isOwnerProtectedPackage(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4f

    .line 168
    invoke-direct {p0, p2, p1}, Lcom/android/server/pm/ProtectedPackages;->isMotoDPMProtectedPackage(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_4f

    .line 171
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->isVaultPackageInVaultContext(ILjava/lang/String;)Z

    move-result v0
    :try_end_4d
    .catchall {:try_start_35 .. :try_end_4d} :catchall_2c

    if-eqz v0, :cond_51

    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    :cond_4f
    move v1, v2

    goto :goto_52

    :cond_51
    nop

    .line 166
    :goto_52
    monitor-exit p0

    return v1

    .line 153
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    :goto_54
    monitor-exit p0

    throw p1
.end method

.method private isVaultPackageInVaultContext(ILjava/lang/String;)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 234
    const-string v0, "com.motorola.securevault"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mContext:Landroid/content/Context;

    .line 235
    invoke-static {v0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 234
    :goto_14
    return v0
.end method


# virtual methods
.method public declared-synchronized getDeviceOwnerOrProfileOwnerPackage(I)Ljava/lang/String;
    .registers 3
    .param p1, "userId"    # I

    monitor-enter p0

    .line 137
    :try_start_1
    iget v0, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceOwnerUserId:I

    if-ne v0, p1, :cond_b

    .line 138
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceOwnerPackage:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    .line 136
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    :catchall_9
    move-exception p1

    goto :goto_1c

    .line 140
    .restart local p1    # "userId":I
    :cond_b
    :try_start_b
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mProfileOwnerPackages:Landroid/util/SparseArray;
    :try_end_d
    .catchall {:try_start_b .. :try_end_d} :catchall_9

    if-nez v0, :cond_12

    .line 141
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 143
    .restart local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    :cond_12
    :try_start_12
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mProfileOwnerPackages:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_9

    monitor-exit p0

    return-object v0

    .line 136
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    :goto_1c
    monitor-exit p0

    throw p1
.end method

.method public isPackageDataProtected(ILjava/lang/String;)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 213
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->hasDeviceOwnerOrProfileOwner(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 214
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->isProtectedPackage(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    .line 213
    :goto_10
    return v0
.end method

.method public isPackageStateProtected(ILjava/lang/String;)Z
    .registers 4
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 204
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->hasDeviceOwnerOrProfileOwner(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 205
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/ProtectedPackages;->isProtectedPackage(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    .line 204
    :goto_10
    return v0
.end method

.method public declared-synchronized setDeviceAndProfileOwnerPackages(ILjava/lang/String;Landroid/util/SparseArray;)V
    .registers 6
    .param p1, "deviceOwnerUserId"    # I
    .param p2, "deviceOwnerPackage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .local p3, "profileOwnerPackages":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    monitor-enter p0

    .line 101
    :try_start_1
    iput p1, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceOwnerUserId:I

    .line 102
    nop

    .line 103
    const/16 v0, -0x2710

    const/4 v1, 0x0

    if-ne p1, v0, :cond_b

    move-object v0, v1

    goto :goto_c

    :cond_b
    move-object v0, p2

    :goto_c
    iput-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mDeviceOwnerPackage:Ljava/lang/String;

    .line 104
    if-nez p3, :cond_11

    goto :goto_15

    .line 105
    :cond_11
    invoke-virtual {p3}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object v1

    :goto_15
    iput-object v1, p0, Lcom/android/server/pm/ProtectedPackages;->mProfileOwnerPackages:Landroid/util/SparseArray;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_19

    .line 106
    monitor-exit p0

    return-void

    .line 100
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "deviceOwnerUserId":I
    .end local p2    # "deviceOwnerPackage":Ljava/lang/String;
    .end local p3    # "profileOwnerPackages":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    :catchall_19
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setOwnerProtectedPackages(ILjava/util/List;)V
    .registers 5
    .param p1, "userId"    # I
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .local p2, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    monitor-enter p0

    .line 111
    if-nez p2, :cond_b

    .line 112
    :try_start_3
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mOwnerProtectedPackages:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_15

    .line 110
    .end local p0    # "this":Lcom/android/server/pm/ProtectedPackages;
    .end local p1    # "userId":I
    .end local p2    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_9
    move-exception p1

    goto :goto_17

    .line 114
    .restart local p1    # "userId":I
    .restart local p2    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_b
    iget-object v0, p0, Lcom/android/server/pm/ProtectedPackages;->mOwnerProtectedPackages:Landroid/util/SparseArray;

    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_9

    .line 116
    :goto_15
    monitor-exit p0

    return-void

    .line 110
    .end local p1    # "userId":I
    .end local p2    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_17
    monitor-exit p0

    throw p1
.end method
