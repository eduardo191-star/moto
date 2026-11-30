.class Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;
.super Landroid/content/BroadcastReceiver;
.source "TestModeTethering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/net/tethering/TestModeTethering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TetheringReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/net/tethering/TestModeTethering;


# direct methods
.method private constructor <init>(Lcom/mediatek/net/tethering/TestModeTethering;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;->this$0:Lcom/mediatek/net/tethering/TestModeTethering;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/net/tethering/TestModeTethering;Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;-><init>(Lcom/mediatek/net/tethering/TestModeTethering;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 85
    if-nez p2, :cond_3

    return-void

    .line 87
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 88
    .local v0, "action":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive: action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MCSS-Tethering"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    const-string v1, "com.mediatek.intent.action.TETHERING_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 92
    const-string v1, "tethering_isconnected"

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    .line 93
    .local v1, "enable":Z
    if-eqz v1, :cond_36

    .line 94
    iget-object v2, p0, Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;->this$0:Lcom/mediatek/net/tethering/TestModeTethering;

    invoke-static {v2}, Lcom/mediatek/net/tethering/TestModeTethering;->-$$Nest$menableUsbTethering(Lcom/mediatek/net/tethering/TestModeTethering;)V

    goto :goto_50

    .line 96
    :cond_36
    iget-object v2, p0, Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;->this$0:Lcom/mediatek/net/tethering/TestModeTethering;

    invoke-static {v2}, Lcom/mediatek/net/tethering/TestModeTethering;->-$$Nest$mdisableUsbTethering(Lcom/mediatek/net/tethering/TestModeTethering;)V

    goto :goto_50

    .line 98
    .end local v1    # "enable":Z
    :cond_3c
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 100
    invoke-static {}, Lcom/mediatek/net/tethering/TestModeTethering;->-$$Nest$sfgetsIsAutoTethering()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 101
    iget-object v1, p0, Lcom/mediatek/net/tethering/TestModeTethering$TetheringReceiver;->this$0:Lcom/mediatek/net/tethering/TestModeTethering;

    invoke-static {v1}, Lcom/mediatek/net/tethering/TestModeTethering;->-$$Nest$menableUsbTethering(Lcom/mediatek/net/tethering/TestModeTethering;)V

    goto :goto_51

    .line 98
    :cond_50
    :goto_50
    nop

    .line 104
    :cond_51
    :goto_51
    return-void
.end method
