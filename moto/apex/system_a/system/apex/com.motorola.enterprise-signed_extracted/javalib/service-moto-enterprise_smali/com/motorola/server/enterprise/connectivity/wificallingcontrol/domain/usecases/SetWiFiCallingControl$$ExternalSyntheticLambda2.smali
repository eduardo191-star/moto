.class public final synthetic Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithException;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;

    iput-boolean p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda2;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda2;->f$1:Z

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->$r8$lambda$iCklgCGn1kjrg531QueMiap-hL8(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;Z)V

    return-void
.end method
