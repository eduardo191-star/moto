.class public final synthetic Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ClientModeImpl;

.field public final synthetic f$1:Landroid/content/Intent;

.field public final synthetic f$2:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Landroid/content/Intent;Landroid/os/Bundle;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iput-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;->f$1:Landroid/content/Intent;

    iput-object p3, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;->f$2:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final send()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;->f$1:Landroid/content/Intent;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda9;->f$2:Landroid/os/Bundle;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/ClientModeImpl;->$r8$lambda$hIyTCAyiElY3O-nlfkxWQdaD0-s(Lcom/android/server/wifi/ClientModeImpl;Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method
