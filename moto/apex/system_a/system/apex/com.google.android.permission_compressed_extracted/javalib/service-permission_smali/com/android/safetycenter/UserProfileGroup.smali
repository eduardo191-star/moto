.class public final Lcom/android/safetycenter/UserProfileGroup;
.super Ljava/lang/Object;
.source "UserProfileGroup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/UserProfileGroup$ProfileType;
    }
.end annotation


# instance fields
.field private final mManagedProfilesUserIds:[I

.field private final mManagedRunningProfilesUserIds:[I

.field private final mPrivateProfileRunning:Z

.field private final mPrivateProfileUserId:I

.field private final mProfileParentUserId:I


# direct methods
.method private constructor <init>(I[I[IIZ)V
    .registers 6

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput p1, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    .line 80
    iput-object p2, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    .line 81
    iput-object p3, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    .line 82
    iput p4, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    .line 83
    iput-boolean p5, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    return-void
.end method

.method public static fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;
    .registers 13

    .line 132
    invoke-static {p1, p0}, Lcom/android/permission/util/UserUtils;->getUserProfiles(ILandroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 133
    invoke-static {p1, p0}, Lcom/android/permission/util/UserUtils;->getProfileParentIdOrSelf(ILandroid/content/Context;)I

    move-result v2

    .line 135
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 136
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [I

    const/4 v4, 0x0

    const/16 v5, -0x2710

    move v6, v4

    move v7, v6

    move v8, v5

    move v5, v7

    .line 143
    :goto_1b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v4, v9, :cond_50

    .line 144
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/UserHandle;

    .line 145
    invoke-virtual {v9}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v9

    .line 147
    invoke-static {v9, p0}, Lcom/android/permission/util/UserUtils;->isManagedProfile(ILandroid/content/Context;)Z

    move-result v10

    if-eqz v10, :cond_42

    add-int/lit8 v10, v5, 0x1

    .line 148
    aput v9, v1, v5

    .line 149
    invoke-static {v9, p0}, Lcom/android/permission/util/UserUtils;->isProfileRunning(ILandroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_40

    add-int/lit8 v5, v6, 0x1

    .line 150
    aput v9, v3, v6

    move v6, v5

    :cond_40
    move v5, v10

    goto :goto_4d

    .line 153
    :cond_42
    invoke-static {v9, p0}, Lcom/android/permission/util/UserUtils;->isPrivateProfile(ILandroid/content/Context;)Z

    move-result v10

    if-eqz v10, :cond_4d

    .line 155
    invoke-static {v9, p0}, Lcom/android/permission/util/UserUtils;->isProfileRunning(ILandroid/content/Context;)Z

    move-result v7

    move v8, v9

    :cond_4d
    :goto_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 159
    :cond_50
    new-instance p0, Lcom/android/safetycenter/UserProfileGroup;

    .line 161
    invoke-static {v1, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    .line 162
    invoke-static {v3, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    move-object v1, p0

    move-object v3, v0

    move v6, v7

    move v5, v8

    invoke-direct/range {v1 .. v6}, Lcom/android/safetycenter/UserProfileGroup;-><init>(I[I[IIZ)V

    .line 166
    invoke-virtual {v1, p1}, Lcom/android/safetycenter/UserProfileGroup;->contains(I)Z

    move-result p0

    if-nez p0, :cond_87

    .line 167
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "User id: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not belong to: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    const-string v0, "UserProfileGroup"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_87
    return-object v1
.end method

.method public static getAllUserProfileGroups(Landroid/content/Context;)Ljava/util/List;
    .registers 6

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 89
    invoke-static {p0}, Lcom/android/permission/util/UserUtils;->getUserHandles(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    .line 90
    :goto_a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_32

    .line 91
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 92
    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    .line 94
    invoke-static {v0, v3}, Lcom/android/safetycenter/UserProfileGroup;->userProfileGroupsContain(Ljava/util/List;I)Z

    move-result v4

    if-eqz v4, :cond_21

    goto :goto_2f

    .line 98
    :cond_21
    invoke-static {p0, v3}, Lcom/android/safetycenter/UserProfileGroup;->fromUser(Landroid/content/Context;I)Lcom/android/safetycenter/UserProfileGroup;

    move-result-object v4

    .line 99
    invoke-virtual {v4, v3}, Lcom/android/safetycenter/UserProfileGroup;->contains(I)Z

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_2f

    .line 103
    :cond_2c
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_32
    return-object v0
.end method

.method private getNumProfiles()I
    .registers 4

    .line 299
    iget-object v0, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    array-length v0, v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 301
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    const/16 v2, -0x2710

    if-ne p0, v2, :cond_c

    const/4 v1, 0x0

    :cond_c
    add-int/2addr v0, v1

    return v0
.end method

.method public static getProfileTypeOfUser(ILandroid/content/Context;)I
    .registers 3

    .line 310
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->isManagedProfile(ILandroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 313
    :cond_8
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->isPrivateProfile(ILandroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x2

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static getUserManagerForUser(ILandroid/content/Context;)Landroid/os/UserManager;
    .registers 2

    .line 185
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->getUserContext(ILandroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 186
    const-class p1, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroid/os/UserManager;

    return-object p0
.end method

.method private static isProfile(ILandroid/content/Context;)Z
    .registers 4

    .line 191
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 193
    :try_start_4
    invoke-static {p0, p1}, Lcom/android/safetycenter/UserProfileGroup;->getUserManagerForUser(ILandroid/content/Context;)Landroid/os/UserManager;

    move-result-object p0

    .line 194
    invoke-virtual {p0}, Landroid/os/UserManager;->isProfile()Z

    move-result p0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 196
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_10
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 197
    throw p0
.end method

.method public static isSupported(ILandroid/content/Context;)Z
    .registers 4

    .line 177
    invoke-static {p0, p1}, Lcom/android/safetycenter/UserProfileGroup;->isProfile(ILandroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 180
    :cond_8
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->isManagedProfile(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 181
    invoke-static {p0, p1}, Lcom/android/permission/util/UserUtils;->isPrivateProfile(ILandroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    return v1
.end method

.method private static userProfileGroupsContain(Ljava/util/List;I)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 110
    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_19

    .line 111
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/UserProfileGroup;

    .line 113
    invoke-virtual {v2, p1}, Lcom/android/safetycenter/UserProfileGroup;->contains(I)Z

    move-result v2

    if-eqz v2, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_19
    return v0
.end method


# virtual methods
.method public contains(I)Z
    .registers 7

    .line 344
    iget v0, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    const/4 v1, 0x1

    if-ne p1, v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    move v2, v0

    .line 348
    :goto_8
    iget-object v3, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    array-length v4, v3

    if-ge v2, v4, :cond_15

    .line 349
    aget v3, v3, v2

    if-ne p1, v3, :cond_12

    return v1

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 354
    :cond_15
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    const/16 v2, -0x2710

    if-eq v2, p0, :cond_1e

    if-ne p1, p0, :cond_1e

    return v1

    :cond_1e
    return v0
.end method

.method containsRunningUserId(II)Z
    .registers 7

    const/4 v0, 0x1

    if-eqz p2, :cond_2f

    const/4 v1, 0x0

    if-eq p2, v0, :cond_20

    const/4 p1, 0x2

    if-eq p2, p1, :cond_1d

    .line 337
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unexpected profile type "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UserProfileGroup"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 335
    :cond_1d
    iget-boolean p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    return p0

    :cond_20
    move p2, v1

    .line 328
    :goto_21
    iget-object v2, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    array-length v3, v2

    if-ge p2, v3, :cond_2e

    .line 329
    aget v2, v2, p2

    if-ne v2, p1, :cond_2b

    return v0

    :cond_2b
    add-int/lit8 p2, p2, 0x1

    goto :goto_21

    :cond_2e
    return v1

    :cond_2f
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 361
    :cond_4
    instance-of v1, p1, Lcom/android/safetycenter/UserProfileGroup;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 362
    :cond_a
    check-cast p1, Lcom/android/safetycenter/UserProfileGroup;

    .line 363
    iget v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    iget v3, p1, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    if-ne v1, v3, :cond_33

    iget-object v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    iget-object v3, p1, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    .line 364
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_33

    iget-object v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    iget-object v3, p1, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    .line 365
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_33

    iget v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    iget v3, p1, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    if-ne v1, v3, :cond_33

    iget-boolean p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    iget-boolean p1, p1, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    if-ne p0, p1, :cond_33

    return v0

    :cond_33
    return v2
.end method

.method public getAllProfilesUserIds()[I
    .registers 7

    .line 212
    invoke-direct {p0}, Lcom/android/safetycenter/UserProfileGroup;->getNumProfiles()I

    move-result v0

    new-array v1, v0, [I

    .line 213
    iget v2, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 214
    iget-object v2, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    array-length v4, v2

    const/4 v5, 0x1

    invoke-static {v2, v3, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 221
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    const/16 v2, -0x2710

    if-eq p0, v2, :cond_1b

    sub-int/2addr v0, v5

    .line 222
    aput p0, v1, v0

    :cond_1b
    return-object v1
.end method

.method public getAllRunningProfilesUserIds()[I
    .registers 7

    .line 235
    invoke-virtual {p0}, Lcom/android/safetycenter/UserProfileGroup;->getNumRunningProfiles()I

    move-result v0

    new-array v1, v0, [I

    .line 236
    iget v2, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 237
    iget-object v2, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    array-length v4, v2

    const/4 v5, 0x1

    invoke-static {v2, v3, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 244
    iget-boolean v2, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    if-eqz v2, :cond_1b

    sub-int/2addr v0, v5

    .line 245
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    aput p0, v1, v0

    :cond_1b
    return-object v1
.end method

.method public getNumRunningProfiles()I
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    .line 294
    iget-boolean p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    add-int/2addr v0, p0

    return v0
.end method

.method public getProfileParentUserId()I
    .registers 1

    .line 202
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    return p0
.end method

.method public getProfilesOfType(I)[I
    .registers 5

    if-eqz p1, :cond_30

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2d

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p1, v1, :cond_1f

    .line 265
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "profiles requested for unexpected profile type "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UserProfileGroup"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    new-array p0, v2, [I

    return-object p0

    .line 262
    :cond_1f
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    const/16 p1, -0x2710

    if-eq p0, p1, :cond_2a

    .line 263
    new-array p1, v0, [I

    aput p0, p1, v2

    return-object p1

    :cond_2a
    new-array p0, v2, [I

    return-object p0

    .line 260
    :cond_2d
    iget-object p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    return-object p0

    .line 258
    :cond_30
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public getRunningProfilesOfType(I)[I
    .registers 5

    if-eqz p1, :cond_30

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2d

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p1, v1, :cond_1f

    .line 285
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected profile type "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UserProfileGroup"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    new-array p0, v2, [I

    return-object p0

    .line 282
    :cond_1f
    iget-boolean p1, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    if-eqz p1, :cond_2a

    .line 283
    new-array p1, v0, [I

    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    aput p0, p1, v2

    return-object p1

    :cond_2a
    new-array p0, v2, [I

    return-object p0

    .line 279
    :cond_2d
    iget-object p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    return-object p0

    .line 277
    :cond_30
    iget p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 5

    .line 373
    iget v0, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    .line 374
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    .line 375
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    .line 376
    invoke-static {v2}, Ljava/util/Arrays;->hashCode([I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    .line 377
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    .line 378
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 373
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 383
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UserProfileGroup{mProfileParentUserId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mProfileParentUserId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mManagedProfilesUserIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedProfilesUserIds:[I

    .line 387
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mManagedRunningProfilesUserIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mManagedRunningProfilesUserIds:[I

    .line 389
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPrivateProfileUserId"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileUserId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPrivateProfileRunning"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/safetycenter/UserProfileGroup;->mPrivateProfileRunning:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
