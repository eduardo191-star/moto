.class public Lcom/android/role/controller/model/PreferredActivity;
.super Ljava/lang/Object;
.source "PreferredActivity.java"


# instance fields
.field private final mActivity:Lcom/android/role/controller/model/RequiredActivity;

.field private final mIntentFilterDatas:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/android/role/controller/model/RequiredActivity;Ljava/util/List;)V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/role/controller/model/PreferredActivity;->mActivity:Lcom/android/role/controller/model/RequiredActivity;

    .line 56
    iput-object p2, p0, Lcom/android/role/controller/model/PreferredActivity;->mIntentFilterDatas:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public configureAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 15

    .line 78
    iget-object v0, p0, Lcom/android/role/controller/model/PreferredActivity;->mActivity:Lcom/android/role/controller/model/RequiredActivity;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/role/controller/model/RequiredComponent;->getQualifyingComponentForPackageAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_6a

    .line 86
    :cond_9
    invoke-static {p3, p2}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p2

    .line 87
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 88
    iget-object p3, p0, Lcom/android/role/controller/model/PreferredActivity;->mIntentFilterDatas:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    const/4 v0, 0x0

    move v1, v0

    :goto_19
    if-ge v1, p3, :cond_6a

    .line 90
    iget-object v2, p0, Lcom/android/role/controller/model/PreferredActivity;->mIntentFilterDatas:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/role/controller/model/IntentFilterData;

    .line 92
    invoke-virtual {v2}, Lcom/android/role/controller/model/IntentFilterData;->createIntentFilter()Landroid/content/IntentFilter;

    move-result-object v3

    .line 93
    const-string v4, "android.intent.category.DEFAULT"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 97
    invoke-virtual {v2}, Lcom/android/role/controller/model/IntentFilterData;->getDataScheme()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_35

    const/high16 v4, 0x200000

    goto :goto_37

    :cond_35
    const/high16 v4, 0x100000

    .line 100
    :goto_37
    invoke-virtual {v2}, Lcom/android/role/controller/model/IntentFilterData;->createIntent()Landroid/content/Intent;

    move-result-object v2

    const/high16 v5, 0xd0000

    .line 101
    invoke-virtual {p2, v2, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 105
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 106
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    move v7, v0

    :goto_4b
    if-ge v7, v6, :cond_64

    .line 109
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/ResolveInfo;

    .line 111
    new-instance v9, Landroid/content/ComponentName;

    iget-object v8, v8, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v9, v10, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_4b

    .line 116
    :cond_64
    invoke-virtual {p2, v3, v4, v5, p1}, Landroid/content/pm/PackageManager;->replacePreferredActivity(Landroid/content/IntentFilter;ILjava/util/List;Landroid/content/ComponentName;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_6a
    :goto_6a
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_29

    .line 133
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_29

    .line 136
    :cond_12
    check-cast p1, Lcom/android/role/controller/model/PreferredActivity;

    .line 137
    iget-object v2, p0, Lcom/android/role/controller/model/PreferredActivity;->mActivity:Lcom/android/role/controller/model/RequiredActivity;

    iget-object v3, p1, Lcom/android/role/controller/model/PreferredActivity;->mActivity:Lcom/android/role/controller/model/RequiredActivity;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    iget-object p0, p0, Lcom/android/role/controller/model/PreferredActivity;->mIntentFilterDatas:Ljava/util/List;

    iget-object p1, p1, Lcom/android/role/controller/model/PreferredActivity;->mIntentFilterDatas:Ljava/util/List;

    .line 138
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    return v0

    :cond_29
    :goto_29
    return v1
.end method

.method public hashCode()I
    .registers 2

    .line 143
    iget-object v0, p0, Lcom/android/role/controller/model/PreferredActivity;->mActivity:Lcom/android/role/controller/model/RequiredActivity;

    iget-object p0, p0, Lcom/android/role/controller/model/PreferredActivity;->mIntentFilterDatas:Ljava/util/List;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PreferredActivity{mActivity="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/role/controller/model/PreferredActivity;->mActivity:Lcom/android/role/controller/model/RequiredActivity;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIntentFilterDatas="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/role/controller/model/PreferredActivity;->mIntentFilterDatas:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
