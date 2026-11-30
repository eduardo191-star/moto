.class public final synthetic Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ClientModeImpl;

.field public final synthetic f$1:Landroid/net/NetworkInfo$DetailedState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iput-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda13;->f$1:Landroid/net/NetworkInfo$DetailedState;

    return-void
.end method


# virtual methods
.method public final send()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$$ExternalSyntheticLambda13;->f$1:Landroid/net/NetworkInfo$DetailedState;

    invoke-static {v0, p0}, Lcom/android/server/wifi/ClientModeImpl;->$r8$lambda$Mjx94RT82nKyrzK5lEIlrXrNMhg(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method
