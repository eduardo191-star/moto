.class public Lcom/android/role/controller/behavior/AssistantRoleBehavior;
.super Ljava/lang/Object;
.source "AssistantRoleBehavior.java"

# interfaces
.implements Lcom/android/role/controller/model/RoleBehavior;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AssistantRoleBehavior"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getQualifyingPackagesInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 97
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p2

    .line 98
    const-class p3, Landroid/app/ActivityManager;

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/ActivityManager;

    .line 99
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 100
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 102
    invoke-virtual {p3}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result p3

    const/4 v1, 0x0

    if-nez p3, :cond_67

    .line 103
    new-instance p3, Landroid/content/Intent;

    const-string v2, "android.service.voice.VoiceInteractionService"

    invoke-direct {p3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_28

    .line 105
    invoke-virtual {p3, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :cond_28
    const v2, 0xc0080

    .line 107
    invoke-virtual {p2, p3, v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p3

    .line 111
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    move v3, v1

    :goto_34
    if-ge v3, v2, :cond_67

    .line 113
    invoke-interface {p3, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 115
    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 116
    invoke-direct {p0, p2, v4}, Lcom/android/role/controller/behavior/AssistantRoleBehavior;->isAssistantVoiceInteractionService(Landroid/content/pm/PackageManager;Landroid/content/pm/ServiceInfo;)Z

    move-result v5

    if-nez v5, :cond_5f

    if-eqz p1, :cond_64

    .line 118
    sget-object v4, Lcom/android/role/controller/behavior/AssistantRoleBehavior;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Package "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " has an unqualified voice interaction service"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_64

    .line 124
    :cond_5f
    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_64
    :goto_64
    add-int/lit8 v3, v3, 0x1

    goto :goto_34

    .line 128
    :cond_67
    new-instance p0, Landroid/content/Intent;

    const-string p3, "android.intent.action.ASSIST"

    invoke-direct {p0, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_73

    .line 130
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :cond_73
    const/high16 p1, 0xd0000

    .line 132
    invoke-virtual {p2, p0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    .line 136
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    :goto_7d
    if-ge v1, p1, :cond_94

    .line 138
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/ResolveInfo;

    .line 140
    iget-object p2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 141
    iget-boolean p3, p2, Landroid/content/pm/ActivityInfo;->exported:Z

    if-nez p3, :cond_8c

    goto :goto_91

    .line 145
    :cond_8c
    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_91
    add-int/lit8 v1, v1, 0x1

    goto :goto_7d

    .line 148
    :cond_94
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private isAssistantVoiceInteractionService(Landroid/content/pm/PackageManager;Landroid/content/pm/ServiceInfo;)Z
    .registers 11

    .line 153
    const-string p0, "android.permission.BIND_VOICE_INTERACTION"

    iget-object v0, p2, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_c

    return v0

    .line 157
    :cond_c
    :try_start_c
    const-string p0, "android.voice_interaction"

    invoke-virtual {p2, p1, p0}, Landroid/content/pm/ServiceInfo;->loadXmlMetaData(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    if-nez p0, :cond_1a

    if-eqz p0, :cond_19

    .line 191
    :cond_16
    :goto_16
    invoke-interface {p0}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_19
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_19} :catch_6d
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_19} :catch_6d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_c .. :try_end_19} :catch_6d

    :cond_19
    return v0

    .line 165
    :cond_1a
    :try_start_1a
    invoke-interface {p0}, Landroid/content/res/XmlResourceParser;->next()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_24

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1a

    .line 172
    :cond_24
    invoke-static {p0}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object p1

    .line 173
    invoke-interface {p1}, Landroid/util/AttributeSet;->getAttributeCount()I

    move-result v1

    const/4 v2, 0x0

    move v4, v0

    move v5, v4

    move-object v3, v2

    :goto_30
    if-ge v4, v1, :cond_59

    .line 175
    invoke-interface {p1, v4}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    move-result v6

    const v7, 0x101043d

    if-eq v6, v7, :cond_52

    const v7, 0x101049c

    if-eq v6, v7, :cond_4d

    const v7, 0x10104f0

    if-eq v6, v7, :cond_46

    goto :goto_56

    .line 183
    :cond_46
    invoke-interface {p1, v4, v0}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    move-result v5

    goto :goto_56

    :catchall_4b
    move-exception p1

    goto :goto_64

    .line 180
    :cond_4d
    invoke-interface {p1, v4}, Landroid/util/AttributeSet;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_56

    .line 177
    :cond_52
    invoke-interface {p1, v4}, Landroid/util/AttributeSet;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2
    :try_end_56
    .catchall {:try_start_1a .. :try_end_56} :catchall_4b

    :goto_56
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    :cond_59
    if-eqz v2, :cond_16

    if-eqz v3, :cond_16

    if-nez v5, :cond_60

    goto :goto_16

    .line 191
    :cond_60
    :try_start_60
    invoke-interface {p0}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_63
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_60 .. :try_end_63} :catch_6d
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_63} :catch_6d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_60 .. :try_end_63} :catch_6d

    return p2

    .line 157
    :goto_64
    :try_start_64
    invoke-interface {p0}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6c

    :catchall_68
    move-exception p0

    :try_start_69
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6c
    throw p1
    :try_end_6d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_69 .. :try_end_6d} :catch_6d
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_6d} :catch_6d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_69 .. :try_end_6d} :catch_6d

    :catch_6d
    return v0
.end method


# virtual methods
.method public bridge synthetic getDefaultHoldersAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->getDefaultHoldersAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getExclusivity()Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-super {p0}, Lcom/android/role/controller/model/RoleBehavior;->getExclusivity()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getFallbackHolderAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->getFallbackHolderAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getQualifyingPackagesAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/role/controller/model/Role;",
            "Landroid/os/UserHandle;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/controller/behavior/AssistantRoleBehavior;->getQualifyingPackagesInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->grantAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->isApplicationVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/content/pm/ApplicationInfo;Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public isAvailableAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 4

    .line 76
    invoke-static {p2, p3}, Lcom/android/role/controller/util/UserUtils;->isProfile(Landroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isPackageQualifiedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 5

    .line 90
    invoke-direct {p0, p2, p3, p4}, Lcom/android/role/controller/behavior/AssistantRoleBehavior;->getQualifyingPackagesInternal(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 91
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    .line 90
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public isVisibleAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 4

    .line 201
    const-string p0, "config_showDefaultAssistant"

    const/4 p1, 0x0

    invoke-static {p0, p1, p2, p3}, Lcom/android/role/controller/model/VisibilityMixin;->isVisible(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic onHolderChangedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 0
    invoke-super {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleBehavior;->onHolderChangedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic onHolderSelectedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->onHolderSelectedAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public onRoleAddedAsUser(Lcom/android/role/controller/model/Role;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 61
    invoke-virtual {p3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->isDeviceUpgrading()Z

    move-result p0

    if-eqz p0, :cond_23

    .line 63
    const-class p0, Landroid/app/role/RoleManager;

    invoke-virtual {p3, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/role/RoleManager;

    .line 64
    invoke-virtual {p1}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Landroid/app/role/RoleManager;->getRoleHoldersAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p0

    .line 65
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_23

    .line 68
    invoke-virtual {p1, p2, p3}, Lcom/android/role/controller/model/Role;->onNoneHolderSelectedAsUser(Landroid/os/UserHandle;Landroid/content/Context;)V

    :cond_23
    return-void
.end method

.method public bridge synthetic revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/role/controller/model/RoleBehavior;->revokeAsUser(Lcom/android/role/controller/model/Role;Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public bridge synthetic shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-super {p0, p1, p2}, Lcom/android/role/controller/model/RoleBehavior;->shouldAllowBypassingQualification(Lcom/android/role/controller/model/Role;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
