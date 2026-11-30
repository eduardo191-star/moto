.class Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$4;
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

.field final synthetic val$error:I


# direct methods
.method constructor <init>(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;I)V
    .registers 3
    .param p1, "this$0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 127
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$4;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    iput p2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$4;->val$error:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$4;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mCaptureCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$700(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$4;->val$error:I

    invoke-interface {v0, v1}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;->onError(I)V

    .line 131
    return-void
.end method
