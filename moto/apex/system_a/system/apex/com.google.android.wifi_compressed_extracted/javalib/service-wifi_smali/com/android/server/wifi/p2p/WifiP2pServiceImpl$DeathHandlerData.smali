.class Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;
.super Ljava/lang/Object;
.source "WifiP2pServiceImpl.java"


# instance fields
.field final mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field final mDisplayId:I

.field final mMessenger:Landroid/os/Messenger;

.field final mUid:I

.field final mWorkSource:Landroid/os/WorkSource;


# direct methods
.method constructor <init>(ILandroid/os/IBinder$DeathRecipient;Landroid/os/Messenger;Landroid/os/WorkSource;I)V
    .registers 6

    .line 715
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 716
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mUid:I

    .line 717
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 718
    iput-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mMessenger:Landroid/os/Messenger;

    .line 719
    iput-object p4, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mWorkSource:Landroid/os/WorkSource;

    .line 720
    iput p5, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 725
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mUid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", deathRecipient="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", messenger="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", worksource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", displayId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;->mDisplayId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
