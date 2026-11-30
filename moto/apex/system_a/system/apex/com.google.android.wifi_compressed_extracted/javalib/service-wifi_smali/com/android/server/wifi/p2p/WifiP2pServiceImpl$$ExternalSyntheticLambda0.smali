.class public final synthetic Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

.field public final synthetic f$1:Landroid/os/IBinder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/os/IBinder;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    invoke-static {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->$r8$lambda$dFyW3oKqWyXTSZ5DO1yQJ_G0-Tg(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Landroid/os/IBinder;)V

    return-void
.end method
