.class public final synthetic Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithException;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;

    iput p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;

    iget p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda2;->f$1:I

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->$r8$lambda$rHi1JGKC6DTvLyCxm8W4GkjIkOc(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;I)V

    return-void
.end method
