.class Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;
.super Ljava/lang/Object;
.source "RttServiceImpl.java"


# instance fields
.field public attributionSource:Ljava/lang/Object;

.field public binder:Landroid/os/IBinder;

.field public callback:Landroid/net/wifi/rtt/IRttCallback;

.field public callingFeatureId:Ljava/lang/String;

.field public callingPackage:Ljava/lang/String;

.field public cmdId:I

.field public dispatchedToNative:Z

.field public dr:Landroid/os/IBinder$DeathRecipient;

.field public isCalledFromPrivilegedContext:Z

.field public peerHandlesTranslated:Z

.field public request:Landroid/net/wifi/rtt/RangingRequest;

.field public uid:I

.field public workSource:Landroid/os/WorkSource;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1925
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1939
    iput v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    .line 1940
    iput-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dispatchedToNative:Z

    .line 1941
    iput-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->peerHandlesTranslated:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 1945
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttRequestInfo: uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->uid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", workSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->workSource:Landroid/os/WorkSource;

    .line 1946
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", binder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->binder:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", dr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    .line 1947
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", callingPackage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callingPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", callingFeatureId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callingFeatureId:Ljava/lang/String;

    .line 1948
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", request="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    .line 1949
    invoke-virtual {v1}, Landroid/net/wifi/rtt/RangingRequest;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1948
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", callback="

    .line 1949
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", cmdId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    .line 1950
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerHandlesTranslated="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->peerHandlesTranslated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isCalledFromPrivilegedContext="

    .line 1951
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->isCalledFromPrivilegedContext:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1952
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
