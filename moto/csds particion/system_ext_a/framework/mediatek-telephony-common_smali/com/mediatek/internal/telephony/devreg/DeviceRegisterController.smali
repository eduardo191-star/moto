.class public Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;
.super Ljava/lang/Object;
.source "DeviceRegisterController.java"


# static fields
.field private static blacklist sDeviceRegisterExt:Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;


# instance fields
.field private blacklist mSmsController:Lcom/mediatek/internal/telephony/MtkUiccSmsController;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 49
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->sDeviceRegisterExt:Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/MtkUiccSmsController;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "controller"    # Lcom/mediatek/internal/telephony/MtkUiccSmsController;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->mSmsController:Lcom/mediatek/internal/telephony/MtkUiccSmsController;

    .line 59
    iput-object p2, p0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->mSmsController:Lcom/mediatek/internal/telephony/MtkUiccSmsController;

    .line 61
    nop

    .line 62
    :try_start_9
    invoke-static {p1}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->getOpFactory(Landroid/content/Context;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    move-result-object v0

    .line 63
    .local v0, "factoryBase":Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;
    invoke-virtual {v0, p1, p0}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;->makeDeviceRegisterExt(Landroid/content/Context;Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;)Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;

    move-result-object v1

    sput-object v1, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->sDeviceRegisterExt:Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_13} :catch_14

    .line 67
    .end local v0    # "factoryBase":Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;
    goto :goto_1f

    .line 64
    :catch_14
    move-exception v0

    .line 65
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 66
    new-instance v1, Lcom/mediatek/internal/telephony/devreg/DefaultDeviceRegisterExt;

    invoke-direct {v1, p1, p0}, Lcom/mediatek/internal/telephony/devreg/DefaultDeviceRegisterExt;-><init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;)V

    sput-object v1, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->sDeviceRegisterExt:Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;

    .line 68
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1f
    return-void
.end method

.method private static blacklist getDeviceRegisterExt()Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;
    .registers 1

    .line 112
    sget-object v0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->sDeviceRegisterExt:Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;

    return-object v0
.end method


# virtual methods
.method public blacklist handleAutoRegMessage(ILjava/lang/String;[B)V
    .registers 5
    .param p1, "subId"    # I
    .param p2, "format"    # Ljava/lang/String;
    .param p3, "pdu"    # [B

    .line 123
    sget-object v0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->sDeviceRegisterExt:Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;

    if-eqz v0, :cond_9

    .line 124
    sget-object v0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->sDeviceRegisterExt:Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;

    invoke-interface {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/devreg/IDeviceRegisterExt;->handleAutoRegMessage(ILjava/lang/String;[B)V

    .line 126
    :cond_9
    return-void
.end method

.method public blacklist sendDataSms(ILjava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 19
    .param p1, "subId"    # I
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 100
    move-object v0, p0

    iget-object v1, v0, Lcom/mediatek/internal/telephony/devreg/DeviceRegisterController;->mSmsController:Lcom/mediatek/internal/telephony/MtkUiccSmsController;

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lcom/mediatek/internal/telephony/MtkUiccSmsController;->sendData(ILjava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    .line 109
    return-void
.end method
