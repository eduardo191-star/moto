.class Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$1;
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

    .line 42
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$1;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$1;->this$0:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    # getter for: Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mSensorTestCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;
    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->access$000(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;

    .line 49
    return-void
.end method
