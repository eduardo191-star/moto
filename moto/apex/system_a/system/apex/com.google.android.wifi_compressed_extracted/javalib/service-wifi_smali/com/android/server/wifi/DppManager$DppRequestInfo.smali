.class Lcom/android/server/wifi/DppManager$DppRequestInfo;
.super Ljava/lang/Object;
.source "DppManager.java"


# instance fields
.field public authRole:I

.field public binder:Landroid/os/IBinder;

.field public bootstrapId:I

.field public callback:Landroid/net/wifi/IDppCallback;

.field public connStatusRequested:Z

.field public dr:Landroid/os/IBinder$DeathRecipient;

.field public isGeneratingSelfConfiguration:Z

.field public networkId:I

.field public packageName:Ljava/lang/String;

.field public peerId:I

.field public startTime:J

.field public uid:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 636
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 644
    iput v0, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    const/4 v0, 0x0

    .line 647
    iput-boolean v0, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    .line 648
    iput-boolean v0, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->connStatusRequested:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/DppManager-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager$DppRequestInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 652
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DppRequestInfo: uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", binder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->binder:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", dr="

    .line 653
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", callback="

    .line 654
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    .line 655
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", authRole="

    .line 656
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bootstrapId="

    .line 657
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->bootstrapId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", nId="

    .line 658
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->networkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", connStatusRequested="

    .line 659
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->connStatusRequested:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
