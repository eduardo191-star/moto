.class public final synthetic Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/enterprise/common/utils/ReleaseLockApplier$RunnableWithReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;->$r8$lambda$K7WCvBKlmafFR2-J8ve3UNyutNE(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/WifiCallingControlOnStateChanged;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
