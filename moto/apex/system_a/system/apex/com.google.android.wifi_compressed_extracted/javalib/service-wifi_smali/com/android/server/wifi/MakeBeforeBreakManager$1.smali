.class Lcom/android/server/wifi/MakeBeforeBreakManager$1;
.super Ljava/lang/Object;
.source "MakeBeforeBreakManager.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/MakeBeforeBreakManager;)V
    .registers 2

    .line 138
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$1;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptivePortalDetected(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 147
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$1;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$monCaptivePortalDetected(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public onInternetValidated(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 141
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$1;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$monInternetValidated(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method
