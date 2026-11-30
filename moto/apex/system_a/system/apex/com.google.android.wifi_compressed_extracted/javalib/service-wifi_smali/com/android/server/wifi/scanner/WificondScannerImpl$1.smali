.class Lcom/android/server/wifi/scanner/WificondScannerImpl$1;
.super Ljava/lang/Object;
.source "WificondScannerImpl.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/scanner/WificondScannerImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/WificondScannerImpl;)V
    .registers 2

    .line 240
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$1;->this$0:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 1

    .line 242
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$1;->this$0:Lcom/android/server/wifi/scanner/WificondScannerImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->-$$Nest$mhandleScanTimeout(Lcom/android/server/wifi/scanner/WificondScannerImpl;)V

    return-void
.end method
