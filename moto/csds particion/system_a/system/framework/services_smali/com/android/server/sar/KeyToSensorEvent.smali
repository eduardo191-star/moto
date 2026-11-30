.class public Lcom/android/server/sar/KeyToSensorEvent;
.super Ljava/lang/Object;
.source "KeyToSensorEvent.java"


# static fields
.field private static final BOTTOM_LEFT_NAME:Ljava/lang/String; = "sar_ch3"

.field private static final BOTTOM_MIDDLE_NAME:Ljava/lang/String; = "sar_ch0"

.field private static final BOTTOM_RIGHT_NAME:Ljava/lang/String; = "sar_ch3"

.field public static CLOSE:I = 0x0

.field private static final DEBUG:Z

.field public static FAR:I = 0x0

.field public static NA:I = 0x0

.field public static NEAR:I = 0x0

.field private static final TAG:Ljava/lang/String; = "KeyToSensorEvent"

.field private static final TOP_LEFT_NAME:Ljava/lang/String; = "sar_ch2"

.field private static final TOP_LEFT_NAME_TWO:Ljava/lang/String; = "sar0_pad4"

.field private static final TOP_RIGHT_NAME:Ljava/lang/String; = "sar_ch4"

.field private static final TOP_RIGHT_NAME_TWO:Ljava/lang/String; = "sar0_pad2"

.field private static final mSkuProperty:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 14
    const-string v0, "KeyToSensorEvent"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_14

    const-string/jumbo v0, "persist.jcf.ft.sar.sensor.debug"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_15

    :cond_14
    goto :goto_17

    :cond_15
    move v0, v2

    goto :goto_18

    :goto_17
    move v0, v1

    :goto_18
    sput-boolean v0, Lcom/android/server/sar/KeyToSensorEvent;->DEBUG:Z

    .line 15
    const-string/jumbo v0, "ro.boot.hardware.sku"

    const-string v3, ""

    invoke-static {v0, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/sar/KeyToSensorEvent;->mSkuProperty:Ljava/lang/String;

    .line 33
    const/4 v0, 0x2

    sput v0, Lcom/android/server/sar/KeyToSensorEvent;->NEAR:I

    sput v1, Lcom/android/server/sar/KeyToSensorEvent;->CLOSE:I

    sput v2, Lcom/android/server/sar/KeyToSensorEvent;->FAR:I

    const/4 v0, -0x1

    sput v0, Lcom/android/server/sar/KeyToSensorEvent;->NA:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parseKeyEvent(Landroid/content/Context;Landroid/view/KeyEvent;)V
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 39
    sget-boolean v0, Lcom/android/server/sar/KeyToSensorEvent;->DEBUG:Z

    const-string/jumbo v1, "parseKeyEvent "

    const-string v2, "KeyToSensorEvent"

    const-string v3, " "

    if-eqz v0, :cond_39

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    invoke-static {v4}, Landroid/view/KeyEvent;->actionToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    :cond_39
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    if-eqz v0, :cond_13c

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_13c

    .line 44
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->NA:I

    .line 45
    .local v0, "distance":I
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v4

    packed-switch v4, :pswitch_data_13e

    goto :goto_58

    .line 53
    :pswitch_4f
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->FAR:I

    goto :goto_58

    .line 50
    :pswitch_52
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->CLOSE:I

    .line 51
    goto :goto_58

    .line 47
    :pswitch_55
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->NEAR:I

    .line 48
    nop

    .line 57
    :goto_58
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v4

    .line 59
    .local v4, "deviceName":Ljava/lang/String;
    sget-boolean v5, Lcom/android/server/sar/KeyToSensorEvent;->DEBUG:Z

    if-eqz v5, :cond_98

    .line 60
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Landroid/view/KeyEvent;->actionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 60
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :cond_98
    const-string v1, "123"

    sget-object v3, Lcom/android/server/sar/KeyToSensorEvent;->mSkuProperty:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string/jumbo v3, "sar_ch0"

    const-string/jumbo v5, "sar_ch2"

    const-string/jumbo v6, "sar_ch4"

    if-eqz v1, :cond_df

    .line 67
    if-eqz v4, :cond_112

    sget v1, Lcom/android/server/sar/KeyToSensorEvent;->NA:I

    if-eq v0, v1, :cond_112

    .line 68
    sget-boolean v1, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SAR:Z

    if-eqz v1, :cond_112

    .line 71
    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c3

    .line 72
    invoke-static {p0}, Lcom/android/server/sar/SarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/SarControl;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/sar/SarControl;->updateTopRight(I)V

    goto :goto_112

    .line 73
    :cond_c3
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d1

    .line 74
    invoke-static {p0}, Lcom/android/server/sar/SarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/SarControl;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/sar/SarControl;->updateBottomRight(I)V

    goto :goto_112

    .line 75
    :cond_d1
    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_112

    .line 76
    invoke-static {p0}, Lcom/android/server/sar/SarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/SarControl;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/sar/SarControl;->updateBottomLeft(I)V

    goto :goto_112

    .line 81
    :cond_df
    if-eqz v4, :cond_112

    sget v1, Lcom/android/server/sar/KeyToSensorEvent;->NA:I

    if-eq v0, v1, :cond_112

    .line 82
    sget-boolean v1, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SAR:Z

    if-eqz v1, :cond_112

    .line 83
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f7

    .line 84
    invoke-static {p0}, Lcom/android/server/sar/SarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/SarControl;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/sar/SarControl;->updateTopLeft(I)V

    goto :goto_112

    .line 85
    :cond_f7
    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_105

    .line 86
    invoke-static {p0}, Lcom/android/server/sar/SarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/SarControl;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/sar/SarControl;->updateTopRight(I)V

    goto :goto_112

    .line 87
    :cond_105
    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_112

    .line 88
    invoke-static {p0}, Lcom/android/server/sar/SarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/SarControl;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/sar/SarControl;->updateBottom(I)V

    .line 94
    :cond_112
    :goto_112
    const-string/jumbo v1, "persist.jcf.grip_sensor"

    const/4 v3, 0x0

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_13c

    .line 95
    invoke-static {p0, v4, v0}, Lcom/android/server/sar/KeyToSensorEvent;->sendBroadcastToApp(Landroid/content/Context;Ljava/lang/String;I)V

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sendBroadcastToApp: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "distance:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .end local v0    # "distance":I
    .end local v4    # "deviceName":Ljava/lang/String;
    :cond_13c
    return-void

    nop

    :pswitch_data_13e
    .packed-switch 0xf3
        :pswitch_55
        :pswitch_52
        :pswitch_4f
    .end packed-switch
.end method

.method private static sendBroadcastToApp(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "deviceName"    # Ljava/lang/String;
    .param p2, "distance"    # I

    .line 103
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.ape.grip_sensor"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 104
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.ape.factory"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 105
    const-string v1, "deviceName"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    const-string v1, "distance"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 107
    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 108
    return-void
.end method
