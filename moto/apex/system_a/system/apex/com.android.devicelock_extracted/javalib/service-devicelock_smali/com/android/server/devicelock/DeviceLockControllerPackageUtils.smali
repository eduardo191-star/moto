.class public final Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;
.super Ljava/lang/Object;
.source "DeviceLockControllerPackageUtils.java"


# static fields
.field static final SERVICE_ACTION:Ljava/lang/String; = "android.app.action.DEVICE_LOCK_CONTROLLER_SERVICE"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mDeviceIdTypeBitmap:I

.field private mServiceInfo:Landroid/content/pm/ServiceInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mDeviceIdTypeBitmap:I

    .line 47
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mContext:Landroid/content/Context;

    .line 48
    return-void
.end method

.method private findServiceInternal(Ljava/lang/StringBuilder;)Landroid/content/pm/ServiceInfo;
    .registers 11
    .param p1, "errorMessage"    # Ljava/lang/StringBuilder;

    .line 74
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.app.action.DEVICE_LOCK_CONTROLLER_SERVICE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 75
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 77
    .local v1, "pm":Landroid/content/pm/PackageManager;
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 79
    const v2, 0x1c0200

    sget-object v3, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentServicesAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    .line 84
    .local v2, "resolveInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    const/4 v3, 0x0

    if-eqz v2, :cond_59

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_24

    goto :goto_59

    .line 90
    :cond_24
    const/4 v4, 0x0

    .line 92
    .local v4, "resultServiceInfo":Landroid/content/pm/ServiceInfo;
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_29
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 93
    .local v6, "resolveInfo":Landroid/content/pm/ResolveInfo;
    iget-object v7, v6, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 95
    .local v7, "serviceInfo":Landroid/content/pm/ServiceInfo;
    iget-object v8, v7, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v8, v8, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v8, v8, 0x1

    if-nez v8, :cond_40

    .line 96
    goto :goto_29

    .line 99
    :cond_40
    if-eqz v4, :cond_48

    .line 100
    const-string v5, "Multiple system services handle android.app.action.DEVICE_LOCK_CONTROLLER_SERVICE."

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    return-object v3

    .line 105
    :cond_48
    move-object v4, v7

    .line 106
    .end local v6    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    .end local v7    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    goto :goto_29

    .line 108
    :cond_4a
    iget-object v5, v4, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v5}, Landroid/content/pm/ApplicationInfo;->isPrivilegedApp()Z

    move-result v5

    if-nez v5, :cond_58

    .line 109
    const-string v5, "Device lock controller must be a privileged app"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    return-object v3

    .line 114
    :cond_58
    return-object v4

    .line 85
    .end local v4    # "resultServiceInfo":Landroid/content/pm/ServiceInfo;
    :cond_59
    :goto_59
    const-string v4, "Service with android.app.action.DEVICE_LOCK_CONTROLLER_SERVICE not found."

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    return-object v3
.end method

.method private getDeviceIdTypeBitmapInternal(Ljava/lang/StringBuilder;)I
    .registers 11
    .param p1, "errorMessage"    # Ljava/lang/StringBuilder;

    .line 132
    invoke-virtual {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->findService(Ljava/lang/StringBuilder;)Landroid/content/pm/ServiceInfo;

    move-result-object v0

    .line 134
    .local v0, "serviceInfo":Landroid/content/pm/ServiceInfo;
    const/4 v1, -0x1

    if-nez v0, :cond_8

    .line 135
    return v1

    .line 138
    :cond_8
    iget-object v2, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 140
    .local v2, "packageName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 141
    .local v3, "pm":Landroid/content/pm/PackageManager;
    const/4 v4, -0x1

    .line 142
    .local v4, "deviceIdTypeBitmap":I
    const/4 v5, 0x0

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 145
    :try_start_15
    invoke-virtual {v3, v2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v5

    .line 146
    .local v5, "resources":Landroid/content/res/Resources;
    const-string v6, "device_id_type_bitmap"

    const-string v7, "integer"

    invoke-virtual {v5, v6, v7, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 148
    .local v6, "resId":I
    if-nez v6, :cond_3a

    .line 149
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Cannot get device_id_type_bitmap from: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    return v1

    .line 153
    :cond_3a
    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1
    :try_end_3e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_3e} :catch_40

    move v4, v1

    .line 156
    .end local v5    # "resources":Landroid/content/res/Resources;
    .end local v6    # "resId":I
    goto :goto_57

    .line 154
    :catch_40
    move-exception v1

    .line 155
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Cannot get resources for package: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    .end local v1    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_57
    return v4
.end method


# virtual methods
.method public declared-synchronized findService(Ljava/lang/StringBuilder;)Landroid/content/pm/ServiceInfo;
    .registers 3
    .param p1, "errorMessage"    # Ljava/lang/StringBuilder;

    monitor-enter p0

    .line 63
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 65
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    if-nez v0, :cond_f

    .line 66
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->findServiceInternal(Ljava/lang/StringBuilder;)Landroid/content/pm/ServiceInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    .line 69
    .end local p0    # "this":Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;
    :cond_f
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mServiceInfo:Landroid/content/pm/ServiceInfo;
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_13

    monitor-exit p0

    return-object v0

    .line 62
    .end local p1    # "errorMessage":Ljava/lang/StringBuilder;
    :catchall_13
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getDeviceIdTypeBitmap(Ljava/lang/StringBuilder;)I
    .registers 3
    .param p1, "errorMessage"    # Ljava/lang/StringBuilder;

    monitor-enter p0

    .line 122
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 124
    iget v0, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mDeviceIdTypeBitmap:I

    if-gez v0, :cond_f

    .line 125
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->getDeviceIdTypeBitmapInternal(Ljava/lang/StringBuilder;)I

    move-result v0

    iput v0, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mDeviceIdTypeBitmap:I

    .line 128
    .end local p0    # "this":Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;
    :cond_f
    iget v0, p0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->mDeviceIdTypeBitmap:I
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_13

    monitor-exit p0

    return v0

    .line 121
    .end local p1    # "errorMessage":Ljava/lang/StringBuilder;
    :catchall_13
    move-exception p1

    monitor-exit p0

    throw p1
.end method
