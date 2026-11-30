.class public Lcom/android/role/controller/model/RequiredActivity;
.super Lcom/android/role/controller/model/RequiredComponent;
.source "RequiredActivity.java"


# direct methods
.method public constructor <init>(Ljava/util/function/Supplier;ILcom/android/role/controller/model/IntentFilterData;Ljava/util/List;ILjava/lang/String;I)V
    .registers 8

    .line 42
    invoke-direct/range {p0 .. p7}, Lcom/android/role/controller/model/RequiredComponent;-><init>(Ljava/util/function/Supplier;ILcom/android/role/controller/model/IntentFilterData;Ljava/util/List;ILjava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected getComponentComponentInfo(Landroid/content/pm/ResolveInfo;)Landroid/content/pm/ComponentInfo;
    .registers 2

    .line 64
    iget-object p0, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    return-object p0
.end method

.method protected getComponentFlags(Landroid/content/pm/ResolveInfo;)I
    .registers 2

    .line 69
    iget-object p0, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget p0, p0, Landroid/content/pm/ActivityInfo;->flags:I

    return p0
.end method

.method protected getComponentPermission(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
    .registers 2

    .line 75
    iget-object p0, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    return-object p0
.end method

.method protected isComponentQualified(Landroid/content/pm/ResolveInfo;)Z
    .registers 2

    .line 58
    iget-object p0, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean p0, p0, Landroid/content/pm/ActivityInfo;->exported:Z

    return p0
.end method

.method protected queryIntentComponentsAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 5

    .line 50
    invoke-static {p4, p3}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/high16 p3, 0x10000

    or-int/2addr p2, p3

    .line 53
    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
