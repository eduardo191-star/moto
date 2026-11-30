.class public abstract Landroid/provider/SearchMediaService;
.super Landroid/app/Service;
.source "SearchMediaService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final blacklist BIND_SEARCH_MEDIA_SERVICE_PERMISSION:Ljava/lang/String; = "com.android.providers.media.permission.BIND_SEARCH_MEDIA_SERVICE"

.field public static final blacklist EXTRA_MEDIA_TYPE_FILTER:Ljava/lang/String; = "android.provider.extra.MEDIA_TYPE_FILTER"

.field public static final blacklist EXTRA_NEXT_PAGE_TOKEN:Ljava/lang/String; = "android.provider.extra.NEXT_PAGE_TOKEN"

.field public static final blacklist EXTRA_SEARCH_RESULTS_PAGE_SIZE:Ljava/lang/String; = "android.provider.extra.SEARCH_RESULTS_PAGE_SIZE"

.field public static final blacklist EXTRA_SEARCH_RESULTS_SORT_ORDER:Ljava/lang/String; = "android.provider.extra.SEARCH_RESULTS_SORT_ORDER"

.field public static final blacklist EXTRA_SORT_BY_RELEVANCE:Ljava/lang/String; = "android.provider.extra.SORT_BY_RELEVANCE"

.field public static final blacklist EXTRA_SORT_BY_TIME:Ljava/lang/String; = "android.provider.extra.SORT_BY_TIME"

.field public static final blacklist SERVICE_INTERFACE:Ljava/lang/String; = "android.provider.SearchMediaService"

.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private final blacklist mInterface:Landroid/provider/ISearchMediaService;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/provider/SearchMediaService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 77
    const-class v0, Landroid/provider/SearchMediaService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/provider/SearchMediaService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 72
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 212
    new-instance v0, Landroid/provider/SearchMediaService$1;

    invoke-direct {v0, p0}, Landroid/provider/SearchMediaService$1;-><init>(Landroid/provider/SearchMediaService;)V

    iput-object v0, p0, Landroid/provider/SearchMediaService;->mInterface:Landroid/provider/ISearchMediaService;

    return-void
.end method


# virtual methods
.method public whitelist onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 149
    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 150
    sget-object v1, Landroid/provider/SearchMediaService;->TAG:Ljava/lang/String;

    const-string v2, "Null intent received"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    return-object v0

    .line 154
    :cond_b
    const-string v1, "android.provider.SearchMediaService"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    .line 155
    sget-object v1, Landroid/provider/SearchMediaService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected action:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return-object v0

    .line 159
    :cond_34
    iget-object v0, p0, Landroid/provider/SearchMediaService;->mInterface:Landroid/provider/ISearchMediaService;

    invoke-interface {v0}, Landroid/provider/ISearchMediaService;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public abstract blacklist onCancelSearch(Ljava/lang/String;)V
.end method

.method public abstract blacklist onSearchMedia(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/OutcomeReceiver;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/provider/SearchMediaResultPage;",
            "Landroid/provider/SearchMediaException;",
            ">;)V"
        }
    .end annotation
.end method
