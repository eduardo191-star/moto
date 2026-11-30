.class Landroid/provider/SearchMediaService$1$1;
.super Ljava/lang/Object;
.source "SearchMediaService.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/provider/SearchMediaService$1;->searchMedia(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/provider/ISearchMediaCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/provider/SearchMediaResultPage;",
        "Landroid/provider/SearchMediaException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist val$callback:Landroid/provider/ISearchMediaCallback;

.field final synthetic blacklist val$searchId:Ljava/lang/String;


# direct methods
.method constructor blacklist <init>(Landroid/provider/SearchMediaService$1;Landroid/provider/ISearchMediaCallback;Ljava/lang/String;)V
    .registers 4
    .param p1, "this$1"    # Landroid/provider/SearchMediaService$1;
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 217
    iput-object p2, p0, Landroid/provider/SearchMediaService$1$1;->val$callback:Landroid/provider/ISearchMediaCallback;

    iput-object p3, p0, Landroid/provider/SearchMediaService$1$1;->val$searchId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onError(Landroid/provider/SearchMediaException;)V
    .registers 6
    .param p1, "searchMediaException"    # Landroid/provider/SearchMediaException;

    .line 231
    :try_start_0
    iget-object v0, p0, Landroid/provider/SearchMediaService$1$1;->val$callback:Landroid/provider/ISearchMediaCallback;

    invoke-interface {v0, p1}, Landroid/provider/ISearchMediaCallback;->onSearchResultsFailure(Landroid/provider/SearchMediaException;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 235
    goto :goto_23

    .line 232
    :catch_6
    move-exception v0

    .line 233
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-static {}, Landroid/provider/SearchMediaService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to send back search error for searchId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/provider/SearchMediaService$1$1;->val$searchId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 236
    .end local v0    # "ex":Landroid/os/RemoteException;
    :goto_23
    return-void
.end method

.method public bridge synthetic whitelist onError(Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 217
    check-cast p1, Landroid/provider/SearchMediaException;

    invoke-virtual {p0, p1}, Landroid/provider/SearchMediaService$1$1;->onError(Landroid/provider/SearchMediaException;)V

    return-void
.end method

.method public blacklist onResult(Landroid/provider/SearchMediaResultPage;)V
    .registers 6
    .param p1, "result"    # Landroid/provider/SearchMediaResultPage;

    .line 221
    :try_start_0
    iget-object v0, p0, Landroid/provider/SearchMediaService$1$1;->val$callback:Landroid/provider/ISearchMediaCallback;

    invoke-interface {v0, p1}, Landroid/provider/ISearchMediaCallback;->onSearchResultsSuccess(Landroid/provider/SearchMediaResultPage;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 225
    goto :goto_23

    .line 222
    :catch_6
    move-exception v0

    .line 223
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-static {}, Landroid/provider/SearchMediaService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to send back search results for searchId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/provider/SearchMediaService$1$1;->val$searchId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    .end local v0    # "ex":Landroid/os/RemoteException;
    :goto_23
    return-void
.end method

.method public bridge synthetic whitelist onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 217
    check-cast p1, Landroid/provider/SearchMediaResultPage;

    invoke-virtual {p0, p1}, Landroid/provider/SearchMediaService$1$1;->onResult(Landroid/provider/SearchMediaResultPage;)V

    return-void
.end method
