.class Lcom/android/server/wifi/WifiDiagnostics$1;
.super Ljava/lang/Object;
.source "WifiDiagnostics.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDiagnostics;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDiagnostics;)V
    .registers 2

    .line 495
    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics$1;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRingBufferData(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V
    .registers 3

    .line 498
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$1;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->onRingBufferData(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V

    return-void
.end method

.method public onWifiAlert(I[B)V
    .registers 3

    .line 503
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$1;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->onWifiAlert(I[B)V

    return-void
.end method
