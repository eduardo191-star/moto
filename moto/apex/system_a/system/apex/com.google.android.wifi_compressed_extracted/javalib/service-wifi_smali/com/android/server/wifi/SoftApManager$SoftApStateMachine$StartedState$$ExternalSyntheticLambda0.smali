.class public final synthetic Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;

    check-cast p1, Landroid/net/wifi/WifiClient;

    check-cast p2, Ljava/lang/Integer;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;->$r8$lambda$5fvJnI5xBzPDgrnaUkZd_pJyQ8E(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;Landroid/net/wifi/WifiClient;Ljava/lang/Integer;)V

    return-void
.end method
