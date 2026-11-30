.class public final synthetic Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

.field public synthetic f$1:Ljava/util/concurrent/Executor;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Executor;

    .line 4
    .line 5
    iget-object v1, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mOnDeviceConfigChangedListener:Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig$$ExternalSyntheticLambda1;

    .line 6
    .line 7
    const-string v2, "appsearch"

    .line 8
    .line 9
    invoke-static {v2, p0, v1}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 10
    .line 11
    .line 12
    sget-object p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->KEYS_TO_ALL_CACHED_VALUES:[Ljava/lang/String;

    .line 13
    .line 14
    invoke-static {v2, p0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->updateCachedValues(Landroid/provider/DeviceConfig$Properties;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method
