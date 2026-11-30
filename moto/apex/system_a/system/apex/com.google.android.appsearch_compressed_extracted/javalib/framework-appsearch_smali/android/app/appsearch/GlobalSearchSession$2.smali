.class Landroid/app/appsearch/GlobalSearchSession$2;
.super Landroid/app/appsearch/aidl/IAppSearchObserverProxy$Stub;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/app/appsearch/GlobalSearchSession;->registerObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;Ljava/util/concurrent/Executor;Landroid/app/appsearch/observer/ObserverCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;

.field final synthetic blacklist val$observer:Landroid/app/appsearch/observer/ObserverCallback;


# direct methods
.method public static synthetic blacklist $r8$lambda$-ZeXO0mqDxLSaMLD55gQ2Uy73dc(Landroid/app/appsearch/GlobalSearchSession$2;Landroid/app/appsearch/AppSearchResult;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/GlobalSearchSession$2;->suppressingErrorCallback(Landroid/app/appsearch/AppSearchResult;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic blacklist $r8$lambda$GOwSVa7bMmjJioRBQ_ZOrUf8YPw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/observer/ObserverCallback;)V
    .registers 6

    .line 1
    invoke-static/range {p0 .. p5}, Landroid/app/appsearch/GlobalSearchSession$2;->lambda$onDocumentChanged$1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/observer/ObserverCallback;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic blacklist $r8$lambda$n24LgJOD6OxtbZBjr9Qmx-gmp3o(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/observer/ObserverCallback;)V
    .registers 4

    .line 1
    invoke-static {p0, p1, p2, p3}, Landroid/app/appsearch/GlobalSearchSession$2;->lambda$onSchemaChanged$0(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/observer/ObserverCallback;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method constructor blacklist <init>(Landroid/app/appsearch/GlobalSearchSession;Ljava/util/concurrent/Executor;Landroid/app/appsearch/observer/ObserverCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1
    iput-object p2, p0, Landroid/app/appsearch/GlobalSearchSession$2;->val$executor:Ljava/util/concurrent/Executor;

    .line 2
    .line 3
    iput-object p3, p0, Landroid/app/appsearch/GlobalSearchSession$2;->val$observer:Landroid/app/appsearch/observer/ObserverCallback;

    .line 4
    .line 5
    invoke-direct {p0}, Landroid/app/appsearch/aidl/IAppSearchObserverProxy$Stub;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private static synthetic blacklist lambda$onDocumentChanged$1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/observer/ObserverCallback;)V
    .registers 12

    .line 1
    new-instance v0, Landroid/app/appsearch/observer/DocumentChangeInfo;

    .line 2
    .line 3
    new-instance v5, Landroid/util/ArraySet;

    .line 4
    .line 5
    invoke-direct {v5, p4}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 6
    .line 7
    .line 8
    move-object v1, p0

    .line 9
    move-object v2, p1

    .line 10
    move-object v3, p2

    .line 11
    move-object v4, p3

    .line 12
    invoke-direct/range {v0 .. v5}, Landroid/app/appsearch/observer/DocumentChangeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 13
    .line 14
    .line 15
    invoke-interface {p5, v0}, Landroid/app/appsearch/observer/ObserverCallback;->onDocumentChanged(Landroid/app/appsearch/observer/DocumentChangeInfo;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method private static synthetic blacklist lambda$onSchemaChanged$0(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/observer/ObserverCallback;)V
    .registers 6

    .line 1
    new-instance v0, Landroid/app/appsearch/observer/SchemaChangeInfo;

    .line 2
    .line 3
    new-instance v1, Landroid/util/ArraySet;

    .line 4
    .line 5
    invoke-direct {v1, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, p0, p1, v1}, Landroid/app/appsearch/observer/SchemaChangeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 9
    .line 10
    .line 11
    invoke-interface {p3, v0}, Landroid/app/appsearch/observer/ObserverCallback;->onSchemaChanged(Landroid/app/appsearch/observer/SchemaChangeInfo;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method private blacklist suppressingErrorCallback(Landroid/app/appsearch/AppSearchResult;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/appsearch/AppSearchResult<",
            "*>;)V"
        }
    .end annotation

    .line 1
    return-void
.end method


# virtual methods
.method public blacklist onDocumentChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/GlobalSearchSession$2;->val$executor:Ljava/util/concurrent/Executor;

    .line 2
    .line 3
    new-instance v1, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda0;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p0, v1, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda0;->f$0:Landroid/app/appsearch/GlobalSearchSession$2;

    .line 9
    .line 10
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Landroid/app/appsearch/GlobalSearchSession$2;->val$observer:Landroid/app/appsearch/observer/ObserverCallback;

    .line 14
    .line 15
    new-instance v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda1;

    .line 16
    .line 17
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p1, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    .line 21
    .line 22
    iput-object p2, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    .line 23
    .line 24
    iput-object p3, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    .line 25
    .line 26
    iput-object p4, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    .line 27
    .line 28
    iput-object p5, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda1;->f$4:Ljava/util/List;

    .line 29
    .line 30
    iput-object p0, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda1;->f$5:Landroid/app/appsearch/observer/ObserverCallback;

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    invoke-static {v0, v1, v2}, Landroid/app/appsearch/SearchSessionUtil;->safeExecute(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;Ljava/lang/Runnable;)V

    .line 36
    .line 37
    .line 38
    return-void
.end method

.method public blacklist onSchemaChanged(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/GlobalSearchSession$2;->val$executor:Ljava/util/concurrent/Executor;

    .line 2
    .line 3
    new-instance v1, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda0;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p0, v1, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda0;->f$0:Landroid/app/appsearch/GlobalSearchSession$2;

    .line 9
    .line 10
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Landroid/app/appsearch/GlobalSearchSession$2;->val$observer:Landroid/app/appsearch/observer/ObserverCallback;

    .line 14
    .line 15
    new-instance v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda2;

    .line 16
    .line 17
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p1, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda2;->f$0:Ljava/lang/String;

    .line 21
    .line 22
    iput-object p2, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 23
    .line 24
    iput-object p3, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda2;->f$2:Ljava/util/List;

    .line 25
    .line 26
    iput-object p0, v2, Landroid/app/appsearch/GlobalSearchSession$2$$ExternalSyntheticLambda2;->f$3:Landroid/app/appsearch/observer/ObserverCallback;

    .line 27
    .line 28
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 29
    .line 30
    .line 31
    invoke-static {v0, v1, v2}, Landroid/app/appsearch/SearchSessionUtil;->safeExecute(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;Ljava/lang/Runnable;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method
