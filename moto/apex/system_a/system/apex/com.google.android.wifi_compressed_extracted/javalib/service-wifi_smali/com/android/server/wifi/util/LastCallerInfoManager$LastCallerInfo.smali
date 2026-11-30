.class public Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;
.super Ljava/lang/Object;
.source "LastCallerInfoManager.java"


# instance fields
.field private mPackageName:Ljava/lang/String;

.field private mPid:I

.field private mTid:I

.field private mToggleState:Z

.field private mUid:I


# direct methods
.method public constructor <init>(IIILjava/lang/String;Z)V
    .registers 6

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 163
    iput p1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mTid:I

    .line 164
    iput p2, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mUid:I

    .line 165
    iput p3, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mPid:I

    .line 166
    iput-object p4, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mPackageName:Ljava/lang/String;

    .line 167
    iput-boolean p5, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mToggleState:Z

    return-void
.end method


# virtual methods
.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 174
    iget-object p0, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getToggleState()Z
    .registers 1

    .line 181
    iget-boolean p0, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mToggleState:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 189
    iget v1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mTid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " pid="

    .line 190
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mPid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " toggleState="

    .line 191
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/util/LastCallerInfoManager$LastCallerInfo;->mToggleState:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 192
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
