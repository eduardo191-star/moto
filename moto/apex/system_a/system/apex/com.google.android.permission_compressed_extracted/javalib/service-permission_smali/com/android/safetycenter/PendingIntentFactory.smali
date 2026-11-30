.class public final Lcom/android/safetycenter/PendingIntentFactory;
.super Ljava/lang/Object;
.source "PendingIntentFactory.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)V
    .registers 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/android/safetycenter/PendingIntentFactory;->mContext:Landroid/content/Context;

    .line 57
    iput-object p2, p0, Lcom/android/safetycenter/PendingIntentFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    return-void
.end method

.method private createIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;
    .registers 6

    .line 101
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 103
    invoke-direct {p0, p2}, Lcom/android/safetycenter/PendingIntentFactory;->shouldAddSettingsHomepageExtra(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 110
    const-string p0, "is_from_settings_homepage"

    const/4 p2, 0x1

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 114
    const-string p0, "with_settings_homepage_extra"

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setIdentifier(Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    :cond_16
    invoke-static {p1, v0}, Lcom/android/safetycenter/PendingIntentFactory;->intentResolvesToActivity(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return-object v0

    .line 124
    :cond_1d
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 125
    invoke-static {p1, p0}, Lcom/android/safetycenter/PendingIntentFactory;->intentResolvesToActivity(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_33

    :cond_31
    if-eqz p4, :cond_34

    :goto_33
    return-object p0

    :cond_34
    const/4 p0, 0x0

    return-object p0
.end method

.method public static createPackageContextAsUser(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/Context;
    .registers 7

    .line 243
    const-string v0, "Package name "

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 246
    :try_start_6
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    const/4 v3, 0x0

    .line 245
    invoke-virtual {p0, p1, v3, p2}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6 .. :try_end_f} :catch_15
    .catchall {:try_start_6 .. :try_end_f} :catchall_13

    .line 251
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_13
    move-exception p0

    goto :goto_31

    :catch_15
    move-exception p0

    .line 248
    :try_start_16
    const-string p2, "PendingIntentFactory"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not found"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2c
    .catchall {:try_start_16 .. :try_end_2c} :catchall_13

    .line 251
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return-object p0

    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 252
    throw p0
.end method

.method public static getActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    .registers 5

    const/high16 v0, 0x20000000

    and-int/2addr v0, p3

    if-nez v0, :cond_10

    .line 209
    invoke-static {p0, p1, p2, p3}, Lcom/android/safetycenter/PendingIntentFactory;->getNullableActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 208
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroid/app/PendingIntent;

    return-object p0

    .line 206
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "flags must not include FLAG_NO_CREATE"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getNonProtectedSystemOnlyBroadcastPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    .registers 6

    const/high16 v0, 0x4000000

    and-int/2addr v0, p3

    if-eqz v0, :cond_28

    const/high16 v0, 0x20000000

    and-int/2addr v0, p3

    if-nez v0, :cond_20

    .line 228
    const-string v0, "android"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 230
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 232
    :try_start_13
    invoke-static {p0, p1, p2, p3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_1b

    .line 234
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_1b
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 235
    throw p0

    .line 226
    :cond_20
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "flags must not include FLAG_NO_CREATE"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 223
    :cond_28
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "flags must include FLAG_IMMUTABLE"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getNullableActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    .registers 6

    .line 190
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 192
    :try_start_4
    invoke-static {p0, p1, p2, p3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_c

    .line 194
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 195
    throw p0
.end method

.method private static intentResolvesToActivity(Landroid/content/Context;Landroid/content/Intent;)Z
    .registers 3

    .line 151
    invoke-static {p0, p1}, Lcom/android/safetycenter/PendingIntentFactory;->resolveActivity(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 155
    :cond_8
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez p0, :cond_d

    return v0

    .line 159
    :cond_d
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1c

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_1c

    .line 161
    iget-boolean p0, p0, Landroid/content/pm/ActivityInfo;->exported:Z

    return p0

    :cond_1c
    const/4 p0, 0x1

    return p0
.end method

.method private static resolveActivity(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/pm/ResolveInfo;
    .registers 6

    .line 168
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 171
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    .line 173
    :try_start_a
    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 175
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_16
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 176
    throw p0
.end method

.method private shouldAddSettingsHomepageExtra(Ljava/lang/String;)Z
    .registers 3

    .line 143
    iget-object p0, p0, Lcom/android/safetycenter/PendingIntentFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    const-string v0, "config_useSettingsHomepageIntentExtra"

    .line 145
    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    .line 146
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 143
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 147
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getPendingIntent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/app/PendingIntent;
    .registers 8

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return-object v0

    .line 83
    :cond_4
    iget-object v1, p0, Lcom/android/safetycenter/PendingIntentFactory;->mContext:Landroid/content/Context;

    invoke-static {v1, p3, p4}, Lcom/android/safetycenter/PendingIntentFactory;->createPackageContextAsUser(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p3

    if-nez p3, :cond_d

    return-object v0

    .line 87
    :cond_d
    invoke-direct {p0, p3, p1, p2, p5}, Lcom/android/safetycenter/PendingIntentFactory;->createIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p0

    if-nez p0, :cond_14

    return-object v0

    :cond_14
    const/4 p1, 0x0

    const/high16 p2, 0x4000000

    .line 91
    invoke-static {p3, p1, p0, p2}, Lcom/android/safetycenter/PendingIntentFactory;->getActivityPendingIntent(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method
