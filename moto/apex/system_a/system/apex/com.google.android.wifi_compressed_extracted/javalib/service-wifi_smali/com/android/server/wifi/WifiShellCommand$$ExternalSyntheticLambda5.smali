.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiShellCommand;

.field public final synthetic f$1:Landroid/net/NetworkRequest;

.field public final synthetic f$2:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;->f$1:Landroid/net/NetworkRequest;

    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;->f$2:Landroid/net/ConnectivityManager$NetworkCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/wifi/WifiShellCommand;

    iget-object v1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;->f$1:Landroid/net/NetworkRequest;

    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda5;->f$2:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$3154V-OKEmVgUyJ_hAThmLLgTRs(Lcom/android/server/wifi/WifiShellCommand;Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method
