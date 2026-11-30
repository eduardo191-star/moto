.class public Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;
.super Ljava/lang/Object;
.source "UsbHelper.java"


# static fields
.field private static final FUNCTION_NONE:Ljava/lang/String; = "none"

.field private static final TAG:Ljava/lang/String; = "UsbHelper"

.field private static mFunction:Ljava/lang/String;

.field private static mIsConnect:Z

.field private static mIsHost:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    const-string v0, "none"

    sput-object v0, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mFunction:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getConnect()I
    .registers 1

    .line 40
    sget-boolean v0, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mIsConnect:Z

    if-nez v0, :cond_b

    sget-boolean v0, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mIsHost:Z

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public static getFunction()Ljava/lang/String;
    .registers 1

    .line 48
    sget-object v0, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mFunction:Ljava/lang/String;

    return-object v0
.end method

.method public static getHost()I
    .registers 1

    .line 44
    sget-boolean v0, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mIsHost:Z

    return v0
.end method

.method private static updateFunction(Landroid/os/Bundle;)Z
    .registers 5
    .param p0, "extras"    # Landroid/os/Bundle;

    .line 52
    if-nez p0, :cond_4

    .line 53
    const/4 v0, 0x0

    return v0

    .line 56
    :cond_4
    const-wide/16 v0, 0x0

    .line 57
    .local v0, "functionMask":J
    const-string v2, "accessory"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 58
    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    .line 60
    :cond_11
    const-string v2, "audio_source"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 61
    const-wide/16 v2, 0x40

    or-long/2addr v0, v2

    .line 63
    :cond_1c
    const-string v2, "midi"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 64
    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    .line 67
    :cond_27
    invoke-static {v0, v1}, Landroid/hardware/usb/UsbManager;->usbFunctionsToString(J)Ljava/lang/String;

    move-result-object v2

    .line 68
    .local v2, "function":Ljava/lang/String;
    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_33

    .line 69
    const-string v2, "none"

    .line 72
    :cond_33
    const-string v3, "none"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    .line 73
    .local v3, "isChanged":Z
    sput-object v2, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mFunction:Ljava/lang/String;

    .line 74
    return v3
.end method

.method public static updateInfo(Landroid/content/Intent;)Z
    .registers 8
    .param p0, "intent"    # Landroid/content/Intent;

    .line 20
    const/4 v0, 0x0

    if-eqz p0, :cond_41

    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_41

    .line 24
    :cond_a
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "connected"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 25
    .local v1, "isConnect":Z
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "host_connected"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 27
    .local v2, "isHost":Z
    sget-boolean v3, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mIsConnect:Z

    const/4 v4, 0x1

    if-eq v3, v1, :cond_25

    move v3, v4

    goto :goto_26

    :cond_25
    move v3, v0

    .line 28
    .local v3, "isConnectChanged":Z
    :goto_26
    sget-boolean v5, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mIsHost:Z

    if-eq v5, v2, :cond_2c

    move v5, v4

    goto :goto_2d

    :cond_2c
    move v5, v0

    .line 29
    .local v5, "isHostChanged":Z
    :goto_2d
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    invoke-static {v6}, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->updateFunction(Landroid/os/Bundle;)Z

    move-result v6

    .line 31
    .local v6, "isFunctionChanged":Z
    sput-boolean v1, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mIsConnect:Z

    .line 32
    sput-boolean v2, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->mIsHost:Z

    .line 35
    if-nez v3, :cond_3f

    if-nez v5, :cond_3f

    if-eqz v6, :cond_40

    :cond_3f
    move v0, v4

    .line 36
    .local v0, "isChanged":Z
    :cond_40
    return v0

    .line 21
    .end local v0    # "isChanged":Z
    .end local v1    # "isConnect":Z
    .end local v2    # "isHost":Z
    .end local v3    # "isConnectChanged":Z
    .end local v5    # "isHostChanged":Z
    .end local v6    # "isFunctionChanged":Z
    :cond_41
    :goto_41
    return v0
.end method
