.class Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;
.super Ljava/lang/Object;
.source "FingerprintSensorTest.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->onServiceCallback(I[B[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;


# direct methods
.method constructor <init>(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)V
    .registers 2
    .param p1, "this$0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 95
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 98
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$100(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/util/Logger;

    move-result-object v0

    const-string v1, "onResultFinish()"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mSensorTestCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$000(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;

    move-result-object v0

    if-eqz v0, :cond_a1

    .line 100
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->resultString:Ljava/lang/StringBuilder;
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$300(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->resultString:Ljava/lang/String;

    .line 101
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->errorString:Ljava/lang/StringBuilder;
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$400(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->errorString:Ljava/lang/String;

    .line 102
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->log:Ljava/lang/StringBuilder;
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$500(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->log:Ljava/lang/String;

    .line 103
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;

    move-result-object v0

    iget-boolean v0, v0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->imageFetched:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_92

    .line 104
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->imageData:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$600(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [B

    iput-object v1, v0, Lcom/fingerprints/extension/sensortest/SensorTestResult;->image:[B

    .line 105
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_69
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->imageData:Ljava/util/ArrayList;
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$600(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_92

    .line 106
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;

    move-result-object v1

    iget-object v1, v1, Lcom/fingerprints/extension/sensortest/SensorTestResult;->image:[B

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->imageData:Ljava/util/ArrayList;
    invoke-static {v2}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$600(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    aput-byte v2, v1, v0

    .line 105
    add-int/lit8 v0, v0, 0x1

    goto :goto_69

    .line 109
    .end local v0    # "i":I
    :cond_92
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mSensorTestCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$000(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;
    invoke-static {v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;->onResult(Lcom/fingerprints/extension/sensortest/SensorTestResult;)V

    .line 111
    :cond_a1
    return-void
.end method
