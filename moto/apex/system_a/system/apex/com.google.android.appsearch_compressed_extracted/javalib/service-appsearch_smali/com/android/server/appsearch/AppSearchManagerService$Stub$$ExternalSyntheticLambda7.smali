.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchUserInstance;

.field public synthetic f$1:Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;

.field public synthetic f$2:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;


# virtual methods
.method public final binderDied()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;->f$1:Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;->f$2:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 8
    .line 9
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v0, v1, p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->unregisterObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverCallback;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
