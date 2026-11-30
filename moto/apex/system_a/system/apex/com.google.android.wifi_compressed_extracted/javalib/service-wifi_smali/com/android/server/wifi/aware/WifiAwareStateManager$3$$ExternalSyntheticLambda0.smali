.class public final synthetic Lcom/android/server/wifi/aware/WifiAwareStateManager$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager$3;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$3;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager$3;

    iput-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/aware/WifiAwareStateManager$3;

    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3$$ExternalSyntheticLambda0;->f$1:Z

    invoke-static {v0, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;->$r8$lambda$5y4mqYJdeVeUM3XTQTEiEtaqtkk(Lcom/android/server/wifi/aware/WifiAwareStateManager$3;Z)V

    return-void
.end method
