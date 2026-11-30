.class public Lcom/android/role/controller/model/RequiredContentProvider;
.super Lcom/android/role/controller/model/RequiredComponent;
.source "RequiredContentProvider.java"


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

    .line 58
    iget-object p0, p1, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    return-object p0
.end method

.method protected getComponentFlags(Landroid/content/pm/ResolveInfo;)I
    .registers 2

    .line 63
    iget-object p0, p1, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget p0, p0, Landroid/content/pm/ProviderInfo;->flags:I

    return p0
.end method

.method protected getComponentPermission(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
    .registers 2

    .line 71
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method protected queryIntentComponentsAsUser(Landroid/content/Intent;ILandroid/os/UserHandle;Landroid/content/Context;)Ljava/util/List;
    .registers 5

    .line 50
    invoke-static {p4, p3}, Lcom/android/role/controller/util/UserUtils;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0

    .line 51
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 52
    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
