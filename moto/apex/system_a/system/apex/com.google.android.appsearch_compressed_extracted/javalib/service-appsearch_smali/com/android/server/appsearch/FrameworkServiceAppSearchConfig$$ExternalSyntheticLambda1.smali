.class public final synthetic Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;


# virtual methods
.method public final onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/provider/DeviceConfig$Properties;->getNamespace()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "appsearch"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_f

    .line 14
    .line 15
    return-void

    .line 16
    :cond_f
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->updateCachedValues(Landroid/provider/DeviceConfig$Properties;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method
