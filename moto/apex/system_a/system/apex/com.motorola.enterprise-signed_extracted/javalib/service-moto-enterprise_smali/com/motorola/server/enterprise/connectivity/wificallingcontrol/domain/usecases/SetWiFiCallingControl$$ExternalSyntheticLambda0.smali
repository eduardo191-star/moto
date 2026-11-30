.class public final synthetic Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->$r8$lambda$3m733LiTEjcTue5tJQ52lrTT2VM(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
