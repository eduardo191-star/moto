.class public Lcom/fingerprints/extension/sensortest/SensorTestResult;
.super Ljava/lang/Object;
.source "SensorTestResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    }
.end annotation


# instance fields
.field public errorCode:I

.field public errorString:Ljava/lang/String;

.field public image:[B

.field public imageFetched:Z

.field public log:Ljava/lang/String;

.field public mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field public resultCode:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

.field public resultString:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;)V
    .registers 3
    .param p1, "resultCode"    # Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 63
    const-string v0, ""

    invoke-direct {p0, p1, v0}, Lcom/fingerprints/extension/sensortest/SensorTestResult;-><init>(Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;Ljava/lang/String;)V

    .line 64
    return-void
.end method

.method public constructor <init>(Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;Ljava/lang/String;)V
    .registers 5
    .param p1, "resultCode"    # Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    .param p2, "resultString"    # Ljava/lang/String;

    .line 67
    const/4 v0, 0x0

    const-string v1, ""

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/fingerprints/extension/sensortest/SensorTestResult;-><init>(Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;Ljava/lang/String;ILjava/lang/String;)V

    .line 68
    return-void
.end method

.method public constructor <init>(Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;Ljava/lang/String;ILjava/lang/String;)V
    .registers 7
    .param p1, "resultCode"    # Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    .param p2, "resultString"    # Ljava/lang/String;
    .param p3, "errorCode"    # I
    .param p4, "errorString"    # Ljava/lang/String;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 75
    const-string v1, "SensorTestResult"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 76
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->resultCode:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 77
    iput-object p2, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->resultString:Ljava/lang/String;

    .line 78
    iput p3, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->errorCode:I

    .line 79
    iput-object p4, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->errorString:Ljava/lang/String;

    .line 80
    new-instance v0, Lcom/fingerprints/extension/util/FpcError;

    invoke-direct {v0, p3}, Lcom/fingerprints/extension/util/FpcError;-><init>(I)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

    .line 81
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 82
    return-void
.end method

.method public constructor <init>(Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "resultCode"    # Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;
    .param p2, "resultString"    # Ljava/lang/String;
    .param p3, "errorCode"    # I
    .param p4, "errorString"    # Ljava/lang/String;
    .param p5, "log"    # Ljava/lang/String;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 85
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->resultCode:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    .line 86
    iput-object p2, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->resultString:Ljava/lang/String;

    .line 87
    iput p3, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->errorCode:I

    .line 88
    iput-object p4, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->errorString:Ljava/lang/String;

    .line 89
    new-instance v0, Lcom/fingerprints/extension/util/FpcError;

    invoke-direct {v0, p3}, Lcom/fingerprints/extension/util/FpcError;-><init>(I)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

    .line 90
    iput-object p5, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->log:Ljava/lang/String;

    .line 91
    return-void
.end method

.method public constructor <init>([B)V
    .registers 4
    .param p1, "buffer"    # [B

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 72
    return-void
.end method


# virtual methods
.method public getErrorCode()Ljava/lang/String;
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError;->getExternalErrorCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getErrorCodeString()Ljava/lang/String;
    .registers 2

    .line 111
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModuleErrorCode()Ljava/lang/String;
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError;->getModuleInternalError()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasErrorCode()Z
    .registers 2

    .line 99
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError;->isError()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SensorTestResult{mFpcSdkErrorCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->mFpcSdkErrorCode:Lcom/fingerprints/extension/util/FpcError;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", resultCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->resultCode:Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", resultString=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->resultString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", errorCode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->errorCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", errorString=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->errorString:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", imageFetched="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->imageFetched:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", image="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->image:[B

    .line 123
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    return-object v0
.end method
