.class Lcom/android/server/wifi/WifiLockManager$UidRec;
.super Ljava/lang/Object;
.source "WifiLockManager.java"


# instance fields
.field mD2dSatisfiesConnectionRequirement:Z

.field mIsFg:Z

.field mIsFgExempted:Z

.field mIsScreenOnExempted:Z

.field mLockCount:I

.field final mUid:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiLockManager;I)V
    .registers 3

    .line 1299
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1295
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFgExempted:Z

    .line 1296
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsScreenOnExempted:Z

    .line 1297
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mD2dSatisfiesConnectionRequirement:Z

    .line 1300
    iput p2, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mUid:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 1304
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UidRec{uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lockCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mLockCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isFg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isFgExempt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFgExempted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isScreenExempt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsScreenOnExempted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", d2dSatisfiesConnection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mD2dSatisfiesConnectionRequirement:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
