.class Lcom/mediatek/server/display/MtkWifiDisplayController$2;
.super Ljava/lang/Object;
.source "MtkWifiDisplayController.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/display/MtkWifiDisplayController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;


# direct methods
.method constructor <init>(Lcom/mediatek/server/display/MtkWifiDisplayController;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/server/display/MtkWifiDisplayController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$2;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 3

    .line 237
    const-string v0, "MtkWifiDisplayController"

    const-string v1, "Stop WiFi scan/reconnect due to scan timer timeout"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$2;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->stopWifiScan(Z)V

    .line 239
    return-void
.end method
