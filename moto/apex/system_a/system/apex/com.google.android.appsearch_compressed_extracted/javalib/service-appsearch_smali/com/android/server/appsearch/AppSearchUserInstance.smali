.class public final Lcom/android/server/appsearch/AppSearchUserInstance;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

.field public volatile mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

.field public final mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/stats/PlatformLogger;Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/android/server/appsearch/AppSearchUserInstance;->mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public setLoggerForTest(Lcom/android/server/appsearch/InternalAppSearchLogger;)V
    .registers 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    check-cast p1, Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 5
    .line 6
    iput-object p1, p0, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 7
    .line 8
    return-void
.end method
