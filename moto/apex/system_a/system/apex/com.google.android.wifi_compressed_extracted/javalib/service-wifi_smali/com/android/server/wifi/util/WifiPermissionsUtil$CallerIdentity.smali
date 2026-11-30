.class public final Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;
.super Ljava/lang/Object;
.source "WifiPermissionsUtil.java"


# instance fields
.field mFeatureId:Ljava/lang/String;

.field mPackageName:Ljava/lang/String;

.field mPid:I

.field mUid:I


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput p1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mUid:I

    .line 117
    iput p2, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mPid:I

    .line 118
    iput-object p3, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mPackageName:Ljava/lang/String;

    .line 119
    iput-object p4, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mFeatureId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFeatureId()Ljava/lang/String;
    .registers 1

    .line 135
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mFeatureId:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 123
    iget p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mUid:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CallerIdentity{Uid= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Pid= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mPid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", PackageName= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", FeatureId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/util/WifiPermissionsUtil$CallerIdentity;->mFeatureId:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
