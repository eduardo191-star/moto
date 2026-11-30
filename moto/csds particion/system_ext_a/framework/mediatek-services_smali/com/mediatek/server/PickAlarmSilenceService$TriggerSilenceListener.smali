.class Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;
.super Landroid/hardware/TriggerEventListener;
.source "PickAlarmSilenceService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/PickAlarmSilenceService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TriggerSilenceListener"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PickUpToAlarmSilence"


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/PickAlarmSilenceService;


# direct methods
.method constructor <init>(Lcom/mediatek/server/PickAlarmSilenceService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/server/PickAlarmSilenceService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 128
    iput-object p1, p0, Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-direct {p0}, Landroid/hardware/TriggerEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onTrigger(Landroid/hardware/TriggerEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/hardware/TriggerEvent;

    .line 134
    const-string v0, "PickUpToAlarmSilence"

    const-string v1, "onTrigger."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v0}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmContext(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$smsendInterruptAlarmBroadcast(Landroid/content/Context;)V

    .line 137
    return-void
.end method
