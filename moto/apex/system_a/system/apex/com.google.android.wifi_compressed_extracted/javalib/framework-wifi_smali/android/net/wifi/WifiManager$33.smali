.class Landroid/net/wifi/WifiManager$33;
.super Landroid/net/wifi/IListListener$Stub;
.source "WifiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/wifi/WifiManager;->getSupportedInterfaceNames(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;

.field final synthetic blacklist val$resultsCallback:Landroid/os/OutcomeReceiver;


# direct methods
.method constructor blacklist <init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 4
    .param p1, "this$0"    # Landroid/net/wifi/WifiManager;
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

    .line 14144
    iput-object p2, p0, Landroid/net/wifi/WifiManager$33;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/net/wifi/WifiManager$33;->val$resultsCallback:Landroid/os/OutcomeReceiver;

    invoke-direct {p0}, Landroid/net/wifi/IListListener$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onResult$0(Ljava/util/List;Landroid/os/OutcomeReceiver;)V
    .registers 4
    .param p0, "value"    # Ljava/util/List;
    .param p1, "resultsCallback"    # Landroid/os/OutcomeReceiver;

    .line 14150
    if-eqz p0, :cond_6

    .line 14151
    invoke-interface {p1, p0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    goto :goto_10

    .line 14153
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Failed to get interface names"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 14157
    :goto_10
    return-void
.end method


# virtual methods
.method public blacklist onResult(Ljava/util/List;)V
    .registers 5
    .param p1, "value"    # Ljava/util/List;

    .line 14147
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 14148
    iget-object v0, p0, Landroid/net/wifi/WifiManager$33;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/net/wifi/WifiManager$33;->val$resultsCallback:Landroid/os/OutcomeReceiver;

    new-instance v2, Landroid/net/wifi/WifiManager$33$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v1}, Landroid/net/wifi/WifiManager$33$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 14158
    return-void
.end method
