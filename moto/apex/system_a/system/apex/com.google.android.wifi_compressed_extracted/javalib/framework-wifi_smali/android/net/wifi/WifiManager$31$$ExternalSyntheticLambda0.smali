.class public final synthetic Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

.field public final synthetic blacklist f$1:Landroid/os/OutcomeReceiver;

.field public final synthetic blacklist f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/os/OutcomeReceiver;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iput-object p2, p0, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;->f$1:Landroid/os/OutcomeReceiver;

    iput-object p3, p0, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    iget-object v1, p0, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;->f$1:Landroid/os/OutcomeReceiver;

    iget-object v2, p0, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Landroid/net/wifi/WifiManager$31;->lambda$onResult$0(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/os/OutcomeReceiver;Ljava/lang/String;)V

    return-void
.end method
