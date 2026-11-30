.class Landroid/provider/SearchMediaService$1;
.super Landroid/provider/ISearchMediaService$Stub;
.source "SearchMediaService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/SearchMediaService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/provider/SearchMediaService;


# direct methods
.method constructor blacklist <init>(Landroid/provider/SearchMediaService;)V
    .registers 2
    .param p1, "this$0"    # Landroid/provider/SearchMediaService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 212
    iput-object p1, p0, Landroid/provider/SearchMediaService$1;->this$0:Landroid/provider/SearchMediaService;

    invoke-direct {p0}, Landroid/provider/ISearchMediaService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist cancelSearch(Ljava/lang/String;)V
    .registers 3
    .param p1, "searchId"    # Ljava/lang/String;

    .line 243
    iget-object v0, p0, Landroid/provider/SearchMediaService$1;->this$0:Landroid/provider/SearchMediaService;

    invoke-virtual {v0, p1}, Landroid/provider/SearchMediaService;->onCancelSearch(Ljava/lang/String;)V

    .line 244
    return-void
.end method

.method public blacklist searchMedia(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/provider/ISearchMediaCallback;)V
    .registers 7
    .param p1, "searchText"    # Ljava/lang/String;
    .param p2, "searchId"    # Ljava/lang/String;
    .param p3, "searchParams"    # Landroid/os/Bundle;
    .param p4, "callback"    # Landroid/provider/ISearchMediaCallback;

    .line 216
    new-instance v0, Landroid/provider/SearchMediaService$1$1;

    invoke-direct {v0, p0, p4, p2}, Landroid/provider/SearchMediaService$1$1;-><init>(Landroid/provider/SearchMediaService$1;Landroid/provider/ISearchMediaCallback;Ljava/lang/String;)V

    .line 238
    .local v0, "receiver":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/provider/SearchMediaResultPage;Landroid/provider/SearchMediaException;>;"
    iget-object v1, p0, Landroid/provider/SearchMediaService$1;->this$0:Landroid/provider/SearchMediaService;

    invoke-virtual {v1, p1, p2, p3, v0}, Landroid/provider/SearchMediaService;->onSearchMedia(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/OutcomeReceiver;)V

    .line 239
    return-void
.end method
