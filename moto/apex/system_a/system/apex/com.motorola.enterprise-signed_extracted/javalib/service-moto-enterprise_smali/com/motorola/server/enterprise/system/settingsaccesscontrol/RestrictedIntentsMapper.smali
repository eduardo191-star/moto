.class public Lcom/motorola/server/enterprise/system/settingsaccesscontrol/RestrictedIntentsMapper;
.super Ljava/lang/Object;
.source "RestrictedIntentsMapper.java"


# instance fields
.field private final mRestrictedIntents:Ljava/util/Set;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/system/settingsaccesscontrol/RestrictedIntentsMapper;->mRestrictedIntents:Ljava/util/Set;

    .line 53
    new-instance p0, Landroid/util/Pair;

    const-string v1, "com.android.permissioncontroller.permission.ui.ManagePermissionsActivity"

    const-string v2, "com.google.android.permissioncontroller"

    invoke-direct {p0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 54
    new-instance p0, Landroid/util/Pair;

    const-string v1, "com.android.permissioncontroller.safetycenter.ui.SafetyCenterActivity"

    invoke-direct {p0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 55
    new-instance p0, Landroid/util/Pair;

    const-string v1, "com.android.permissioncontroller.safetycenter.ui.SafetyCenterQsActivity"

    invoke-direct {p0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public isIntentRestricted(Landroid/content/Intent;)Z
    .registers 5

    .line 59
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 65
    :cond_8
    new-instance v0, Landroid/util/Pair;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 66
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/settingsaccesscontrol/RestrictedIntentsMapper;->mRestrictedIntents:Ljava/util/Set;

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    .line 67
    sget-object v0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " component: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", hasRestriction: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method
