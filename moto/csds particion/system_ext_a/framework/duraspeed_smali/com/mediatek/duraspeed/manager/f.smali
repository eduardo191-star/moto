.class public Lcom/mediatek/duraspeed/manager/f;
.super Landroid/content/BroadcastReceiver;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/mediatek/duraspeed/manager/DuraSpeedService;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/f;->a:Landroid/content/Context;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/mediatek/duraspeed/manager/f;->b:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public a(Landroid/content/BroadcastReceiver;)V
    .registers 8

    .line 1
    new-instance v3, Landroid/content/IntentFilter;

    .line 2
    .line 3
    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    .line 7
    .line 8
    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v0, "android.intent.action.TIME_SET"

    .line 12
    .line 13
    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v0, "android.intent.action.ACTION_SHUTDOWN"

    .line 17
    .line 18
    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const-string v0, "android.intent.action.USER_SWITCHED"

    .line 22
    .line 23
    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/f;->a:Landroid/content/Context;

    .line 27
    .line 28
    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    .line 29
    .line 30
    const/4 v4, 0x0

    .line 31
    const/4 v5, 0x0

    .line 32
    move-object v1, p1

    .line 33
    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x2

    .line 10
    const/4 v2, 0x0

    .line 11
    const/4 v3, 0x3

    .line 12
    const/4 v4, 0x1

    .line 13
    sparse-switch v0, :sswitch_data_6c

    .line 14
    .line 15
    .line 16
    goto :goto_38

    .line 17
    :sswitch_10
    const-string v0, "android.intent.action.ACTION_SHUTDOWN"

    .line 18
    .line 19
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    if-eqz p1, :cond_38

    .line 24
    .line 25
    move p1, v4

    .line 26
    goto :goto_39

    .line 27
    :sswitch_1a
    const-string v0, "android.intent.action.USER_SWITCHED"

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_38

    .line 34
    .line 35
    move p1, v3

    .line 36
    goto :goto_39

    .line 37
    :sswitch_24
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    .line 38
    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-eqz p1, :cond_38

    .line 44
    .line 45
    move p1, v2

    .line 46
    goto :goto_39

    .line 47
    :sswitch_2e
    const-string v0, "android.intent.action.TIME_SET"

    .line 48
    .line 49
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    if-eqz p1, :cond_38

    .line 54
    .line 55
    move p1, v1

    .line 56
    goto :goto_39

    .line 57
    :cond_38
    :goto_38
    const/4 p1, -0x1

    .line 58
    :goto_39
    if-eqz p1, :cond_66

    .line 59
    .line 60
    if-eq p1, v4, :cond_60

    .line 61
    .line 62
    if-eq p1, v1, :cond_5a

    .line 63
    .line 64
    if-eq p1, v3, :cond_42

    .line 65
    .line 66
    goto :goto_6b

    .line 67
    :cond_42
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    if-eqz p1, :cond_54

    .line 72
    .line 73
    const-string p2, "android.intent.extra.user_handle"

    .line 74
    .line 75
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    check-cast p1, Ljava/lang/Integer;

    .line 80
    .line 81
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 82
    .line 83
    .line 84
    move-result v2

    .line 85
    :cond_54
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/f;->b:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 86
    .line 87
    invoke-virtual {p0, v2}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->onUserSwitched(I)V

    .line 88
    .line 89
    .line 90
    goto :goto_6b

    .line 91
    :cond_5a
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/f;->b:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 92
    .line 93
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->onTimeChanged()V

    .line 94
    .line 95
    .line 96
    goto :goto_6b

    .line 97
    :cond_60
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/f;->b:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 98
    .line 99
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->onShutdown()V

    .line 100
    .line 101
    .line 102
    goto :goto_6b

    .line 103
    :cond_66
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/f;->b:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 104
    .line 105
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->onBootCompleted()V

    .line 106
    .line 107
    .line 108
    :goto_6b
    return-void

    .line 109
    :sswitch_data_6c
    .sparse-switch
        0x1e1f7f95 -> :sswitch_2e
        0x2f94f923 -> :sswitch_24
        0x392cb822 -> :sswitch_1a
        0x741706da -> :sswitch_10
    .end sparse-switch
.end method
