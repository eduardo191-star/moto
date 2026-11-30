.class public abstract Lcom/android/server/appsearch/appsindexer/AppIndexerVersions;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final CURR_APP_INDEXER_VERSION:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    sget-boolean v0, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 6
    .line 7
    .line 8
    :cond_7
    sget-boolean v0, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableDynamicAppFunctions:Z

    .line 9
    .line 10
    if-eqz v0, :cond_d

    .line 11
    .line 12
    const/4 v0, 0x2

    .line 13
    goto :goto_e

    .line 14
    :cond_d
    const/4 v0, 0x1

    .line 15
    :goto_e
    sput v0, Lcom/android/server/appsearch/appsindexer/AppIndexerVersions;->CURR_APP_INDEXER_VERSION:I

    .line 16
    .line 17
    return-void
.end method
