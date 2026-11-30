.class public final synthetic Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->enforceLock(Ljava/lang/Object;)V

    return-void
.end method
