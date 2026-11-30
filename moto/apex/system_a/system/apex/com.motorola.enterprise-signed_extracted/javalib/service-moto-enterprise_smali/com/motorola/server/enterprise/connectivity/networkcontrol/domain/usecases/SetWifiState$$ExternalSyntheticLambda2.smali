.class public final synthetic Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithException;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;

    iput p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;

    iget p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda2;->f$1:I

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->$r8$lambda$YIzr6mp2BsxtXx_FMr4r5q6EUvE(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;I)V

    return-void
.end method
