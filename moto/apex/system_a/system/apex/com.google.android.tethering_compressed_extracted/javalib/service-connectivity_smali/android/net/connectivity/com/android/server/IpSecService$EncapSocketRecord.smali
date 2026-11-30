.class final Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;
.super Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;
.source "IpSecService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "EncapSocketRecord"
.end annotation


# instance fields
.field private final mFamily:I

.field private final mPort:I

.field private mSocket:Ljava/io/FileDescriptor;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/IpSecService;ILjava/io/FileDescriptor;II)V
    .registers 6

    .line 1032
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;-><init>(Landroid/net/connectivity/com/android/server/IpSecService;I)V

    .line 1033
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mSocket:Ljava/io/FileDescriptor;

    .line 1034
    iput p4, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mPort:I

    .line 1035
    iput p5, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mFamily:I

    return-void
.end method


# virtual methods
.method public freeUnderlyingResources()V
    .registers 3

    .line 1041
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Closing port "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IpSecService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mSocket:Ljava/io/FileDescriptor;

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    const/4 v0, 0x0

    .line 1043
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mSocket:Ljava/io/FileDescriptor;

    .line 1045
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;->give()V

    return-void
.end method

.method public getFamily()I
    .registers 1

    .line 1057
    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mFamily:I

    return p0
.end method

.method public getPort()I
    .registers 1

    .line 1049
    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mPort:I

    return p0
.end method

.method protected getResourceTracker()Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;
    .registers 1

    .line 1062
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->mSocketQuotaTracker:Landroid/net/connectivity/com/android/server/IpSecService$ResourceTracker;

    return-object p0
.end method

.method public invalidate()V
    .registers 2

    .line 1067
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->getUserRecord()Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->mResourceId:I

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/IpSecService$UserRecord;->removeEncapSocketRecord(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1072
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{super="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1074
    invoke-super {p0}, Landroid/net/connectivity/com/android/server/IpSecService$OwnedResourceRecord;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSocket="

    .line 1075
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mSocket:Ljava/io/FileDescriptor;

    .line 1076
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPort="

    .line 1077
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/IpSecService$EncapSocketRecord;->mPort:I

    .line 1078
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    .line 1079
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1080
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
