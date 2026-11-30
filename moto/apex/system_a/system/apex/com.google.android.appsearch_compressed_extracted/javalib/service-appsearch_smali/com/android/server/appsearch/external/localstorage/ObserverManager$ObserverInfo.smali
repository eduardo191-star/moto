.class public final Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public volatile mDocumentChanges:Ljava/util/Map;

.field public mExecutor:Ljava/util/concurrent/Executor;

.field public mListeningPackageAccess:Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

.field public mObserverCallback:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

.field public mObserverSpec:Landroid/app/appsearch/observer/ObserverSpec;

.field public volatile mSchemaChanges:Ljava/util/Map;
