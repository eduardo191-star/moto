.class Lcom/android/server/wifi/TwtManager$ClientModeImplListenerInternal;
.super Ljava/lang/Object;
.source "TwtManager.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/TwtManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/TwtManager;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcom/android/server/wifi/TwtManager$ClientModeImplListenerInternal;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/TwtManager;Lcom/android/server/wifi/TwtManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/TwtManager$ClientModeImplListenerInternal;-><init>(Lcom/android/server/wifi/TwtManager;)V

    return-void
.end method


# virtual methods
.method public onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 114
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 115
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$ClientModeImplListenerInternal;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0}, Lcom/android/server/wifi/TwtManager;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/TwtManager;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 116
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager$ClientModeImplListenerInternal;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {p0}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mreset(Lcom/android/server/wifi/TwtManager;)V

    :cond_1b
    return-void
.end method
