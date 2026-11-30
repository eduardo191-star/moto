.class public final synthetic Landroid/net/wifi/WifiManager$33$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/List;

.field public final synthetic blacklist f$1:Landroid/os/OutcomeReceiver;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/List;Landroid/os/OutcomeReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/wifi/WifiManager$33$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    iput-object p2, p0, Landroid/net/wifi/WifiManager$33$$ExternalSyntheticLambda0;->f$1:Landroid/os/OutcomeReceiver;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/wifi/WifiManager$33$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    iget-object v1, p0, Landroid/net/wifi/WifiManager$33$$ExternalSyntheticLambda0;->f$1:Landroid/os/OutcomeReceiver;

    invoke-static {v0, v1}, Landroid/net/wifi/WifiManager$33;->lambda$onResult$0(Ljava/util/List;Landroid/os/OutcomeReceiver;)V

    return-void
.end method
