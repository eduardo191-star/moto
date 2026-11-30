.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;
.super Ljava/lang/Object;
.source "DevicePolicyManagerAdapter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->mContext:Landroid/content/Context;

    .line 30
    return-void
.end method

.method private getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;
    .registers 3

    .line 294
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->mContext:Landroid/content/Context;

    const-string v1, "device_policy"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    return-object v0
.end method

.method private static getManagedUserHandle(Landroid/os/UserManager;)Landroid/os/UserHandle;
    .registers 7
    .param p0, "userManager"    # Landroid/os/UserManager;

    .line 102
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    .line 103
    .local v0, "userId":I
    invoke-virtual {p0, v0}, Landroid/os/UserManager;->getProfiles(I)Ljava/util/List;

    move-result-object v1

    .line 104
    .local v1, "profiles":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    const/4 v2, 0x0

    .line 105
    .local v2, "managedUserHandle":Landroid/os/UserHandle;
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_27

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/UserInfo;

    .line 106
    .local v4, "user":Landroid/content/pm/UserInfo;
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v5

    if-eqz v5, :cond_25

    .line 107
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    .line 108
    goto :goto_27

    .line 106
    :cond_25
    nop

    .line 110
    .end local v4    # "user":Landroid/content/pm/UserInfo;
    goto :goto_d

    .line 111
    :cond_27
    :goto_27
    return-object v2
.end method

.method private getParentProfileInstance()Landroid/app/admin/DevicePolicyManager;
    .registers 10

    .line 78
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 79
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v1

    .line 81
    .local v1, "userManager":Landroid/os/UserManager;
    if-nez v0, :cond_15

    .line 82
    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    const/4 v2, 0x0

    return-object v2

    .line 86
    :cond_15
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 87
    .local v2, "token":J
    invoke-static {v1}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getManagedUserHandle(Landroid/os/UserManager;)Landroid/os/UserHandle;

    move-result-object v4

    .line 88
    .local v4, "profileHandle":Landroid/os/UserHandle;
    const/4 v5, 0x0

    .line 89
    .local v5, "parent":Landroid/app/admin/DevicePolicyManager;
    if-eqz v4, :cond_37

    .line 91
    nop

    .line 92
    :try_start_21
    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v6

    .line 91
    invoke-virtual {v0, v6}, Landroid/app/admin/DevicePolicyManager;->getParentProfileInstance(Landroid/content/pm/UserInfo;)Landroid/app/admin/DevicePolicyManager;

    move-result-object v6
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_2d} :catch_2f

    move-object v5, v6

    .line 95
    goto :goto_37

    .line 93
    :catch_2f
    move-exception v6

    .line 94
    .local v6, "e":Ljava/lang/Exception;
    sget-object v7, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v8, "Couldn\'t getDevicePolicyManagerParent"

    invoke-static {v7, v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .end local v6    # "e":Ljava/lang/Exception;
    :cond_37
    :goto_37
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 98
    if-eqz v5, :cond_3e

    move-object v6, v5

    goto :goto_3f

    :cond_3e
    move-object v6, v0

    :goto_3f
    return-object v6
.end method


# virtual methods
.method public getActionDeviceOwnerChangedName()Ljava/lang/String;
    .registers 2

    .line 41
    const-string v0, "android.app.action.DEVICE_OWNER_CHANGED"

    return-object v0
.end method

.method public getActionProfileOwnerChangedName()Ljava/lang/String;
    .registers 2

    .line 45
    const-string v0, "android.app.action.PROFILE_OWNER_CHANGED"

    return-object v0
.end method

.method public getAddDeviceAdminComponentName()Ljava/lang/String;
    .registers 2

    .line 49
    const-string v0, "android.app.extra.DEVICE_ADMIN"

    return-object v0
.end method

.method public getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;
    .registers 4

    .line 172
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 174
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 175
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    const/4 v1, 0x0

    return-object v1

    .line 179
    :cond_f
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;

    move-result-object v1

    return-object v1
.end method

.method public getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;
    .registers 4

    .line 227
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 229
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 230
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    const/4 v1, 0x0

    return-object v1

    .line 234
    :cond_f
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->getDeviceOwnerComponentOnCallingUser()Landroid/content/ComponentName;

    move-result-object v1

    return-object v1
.end method

.method public getDeviceOwnerUserId()I
    .registers 4

    .line 205
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 207
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_10

    .line 208
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    const/16 v1, -0x2710

    return v1

    .line 212
    :cond_10
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->getDeviceOwnerUserId()I

    move-result v1

    return v1
.end method

.method public getPolicyDisabledState()I
    .registers 2

    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public getPolicyEnabledState()I
    .registers 2

    .line 37
    const/4 v0, 0x1

    return v0
.end method

.method public getProfileOwner()Landroid/content/ComponentName;
    .registers 4
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 161
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 163
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 164
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    const/4 v1, 0x0

    return-object v1

    .line 168
    :cond_f
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->getProfileOwner()Landroid/content/ComponentName;

    move-result-object v1

    return-object v1
.end method

.method public getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;
    .registers 5
    .param p1, "user"    # Landroid/os/UserHandle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 149
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 151
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 152
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    const/4 v1, 0x0

    return-object v1

    .line 156
    :cond_f
    invoke-virtual {v0, p1}, Landroid/app/admin/DevicePolicyManager;->getProfileOwnerAsUser(Landroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object v1

    return-object v1
.end method

.method public isDeviceManaged()Z
    .registers 4

    .line 216
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 218
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 219
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const/4 v1, 0x0

    return v1

    .line 223
    :cond_f
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->isDeviceManaged()Z

    move-result v1

    return v1
.end method

.method public isDeviceOwnerApp(Ljava/lang/String;)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 194
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 196
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 197
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    const/4 v1, 0x0

    return v1

    .line 201
    :cond_f
    invoke-virtual {v0, p1}, Landroid/app/admin/DevicePolicyManager;->isDeviceOwnerApp(Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method public isOrganizationOwnedDeviceWithManagedProfile()Z
    .registers 4

    .line 137
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 139
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 140
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    const/4 v1, 0x0

    return v1

    .line 144
    :cond_f
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result v1

    return v1
.end method

.method public isProfileOwnerApp(Ljava/lang/String;)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 183
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 185
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_f

    .line 186
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    const/4 v1, 0x0

    return v1

    .line 190
    :cond_f
    invoke-virtual {v0, p1}, Landroid/app/admin/DevicePolicyManager;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method public resetMinimumRequiredWifiSecurityLevelByMotoDpms()V
    .registers 4

    .line 283
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 285
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 286
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    return-void

    .line 290
    :cond_e
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->resetMinimumRequiredWifiSecurityLevelByMotoDpms()V

    .line 291
    return-void
.end method

.method public resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 5
    .param p1, "key"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 127
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getParentProfileInstance()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 129
    .local v0, "mParentDevicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_d

    .line 130
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get a parent DevicePolicyManager instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    :cond_d
    invoke-virtual {v0, p1}, Landroid/app/admin/DevicePolicyManager;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    .line 134
    return-void
.end method

.method public resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    .registers 5
    .param p1, "key"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 115
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 117
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 118
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    return-void

    .line 122
    :cond_e
    invoke-virtual {v0, p1}, Landroid/app/admin/DevicePolicyManager;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    .line 123
    return-void
.end method

.method public resetWifiSsidPolicyByMotoDpms()V
    .registers 4

    .line 261
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 263
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 264
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    return-void

    .line 268
    :cond_e
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->resetWifiSsidPolicyByMotoDpms()V

    .line 269
    return-void
.end method

.method public setActiveAdmin(Landroid/content/ComponentName;ZI)V
    .registers 7
    .param p1, "policyReceiver"    # Landroid/content/ComponentName;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "refreshing"    # Z
    .param p3, "userHandle"    # I

    .line 239
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 241
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 242
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    return-void

    .line 246
    :cond_e
    invoke-virtual {v0, p1, p2, p3}, Landroid/app/admin/DevicePolicyManager;->setActiveAdmin(Landroid/content/ComponentName;ZI)V

    .line 247
    return-void
.end method

.method public setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V
    .registers 5
    .param p1, "level"    # I

    .line 272
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 274
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 275
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    return-void

    .line 279
    :cond_e
    invoke-virtual {v0, p1}, Landroid/app/admin/DevicePolicyManager;->setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V

    .line 280
    return-void
.end method

.method public setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "enabled"    # Z
    .param p3, "feature"    # Ljava/lang/String;

    .line 67
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getParentProfileInstance()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 69
    .local v0, "mParentDevicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 70
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get a parent DevicePolicyManager instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    return-void

    .line 74
    :cond_e
    invoke-virtual {v0, p1, p2, p3}, Landroid/app/admin/DevicePolicyManager;->setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 75
    return-void
.end method

.method public setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7
    .param p1, "key"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "enabled"    # Z
    .param p3, "feature"    # Ljava/lang/String;

    .line 54
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 56
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 57
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    return-void

    .line 61
    :cond_e
    invoke-virtual {v0, p1, p2, p3}, Landroid/app/admin/DevicePolicyManager;->setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 62
    return-void
.end method

.method public setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 5
    .param p1, "wifiPolicy"    # Landroid/app/admin/WifiSsidPolicy;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 250
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v0

    .line 252
    .local v0, "devicePolicyManager":Landroid/app/admin/DevicePolicyManager;
    if-nez v0, :cond_e

    .line 253
    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DevicePolicyManagerAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Couldn\'t get DevicePolicyManager class instance"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    return-void

    .line 257
    :cond_e
    invoke-virtual {v0, p1}, Landroid/app/admin/DevicePolicyManager;->setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V

    .line 258
    return-void
.end method
