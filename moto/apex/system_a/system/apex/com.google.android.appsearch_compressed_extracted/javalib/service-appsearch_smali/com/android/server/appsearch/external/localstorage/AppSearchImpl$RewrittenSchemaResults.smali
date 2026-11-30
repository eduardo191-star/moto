.class Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field final mDeletedPrefixedTypes:Ljava/util/Set;

.field final mRewrittenPrefixedTypes:Ljava/util/Map;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArraySet;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;->mDeletedPrefixedTypes:Ljava/util/Set;

    .line 10
    .line 11
    new-instance v0, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;->mRewrittenPrefixedTypes:Ljava/util/Map;

    .line 17
    .line 18
    return-void
.end method
