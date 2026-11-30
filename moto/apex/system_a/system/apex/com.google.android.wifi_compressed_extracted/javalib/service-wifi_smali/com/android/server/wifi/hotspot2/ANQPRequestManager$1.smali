.class Lcom/android/server/wifi/hotspot2/ANQPRequestManager$1;
.super Ljava/lang/Object;
.source "ANQPRequestManager.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$1;->this$0:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$1;->this$0:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->-$$Nest$fputmAnqpRequestPending(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;Z)V

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPRequestManager$1;->this$0:Lcom/android/server/wifi/hotspot2/ANQPRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/ANQPRequestManager;->-$$Nest$mprocessNextRequest(Lcom/android/server/wifi/hotspot2/ANQPRequestManager;)V

    return-void
.end method
