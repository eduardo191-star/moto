.class public final synthetic Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WakeupController;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WakeupController;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WakeupController;

    return-void
.end method


# virtual methods
.method public final onChange(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WakeupController;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WakeupController;->$r8$lambda$K92DjcVClgDhQSdJ-O5A92mKgx8(Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method
