.class public final Lcom/android/server/appsearch/AppSearchManagerService$1;
.super Lcom/android/server/appsearch/stats/PlatformLogger;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic val$statsList:Ljava/util/List;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;Ljava/util/List;)V
    .registers 4

    .line 1
    iput-object p3, p0, Lcom/android/server/appsearch/AppSearchManagerService$1;->val$statsList:Ljava/util/List;

    .line 2
    .line 3
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$1;->val$statsList:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method
