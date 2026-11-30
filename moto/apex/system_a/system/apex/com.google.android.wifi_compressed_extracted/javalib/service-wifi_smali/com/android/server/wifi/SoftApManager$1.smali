.class Lcom/android/server/wifi/SoftApManager$1;
.super Ljava/lang/Object;
.source "SoftApManager.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SoftApManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SoftApManager;)V
    .registers 2

    .line 208
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$1;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onL2Connected(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 211
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$1;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$monL2Connected(Lcom/android/server/wifi/SoftApManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method
