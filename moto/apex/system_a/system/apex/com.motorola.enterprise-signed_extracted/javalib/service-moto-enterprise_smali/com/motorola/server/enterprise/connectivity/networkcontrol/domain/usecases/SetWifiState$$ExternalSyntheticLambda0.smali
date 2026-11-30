.class public final synthetic Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->releaseLock()Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method
