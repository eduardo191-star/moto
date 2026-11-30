.class public Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;
.super Ljava/lang/Object;
.source "ScreenHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenHelper"

.field private static mScreen:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 9
    sget-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    sput-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->mScreen:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getScreen()I
    .registers 1

    .line 40
    sget-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->mScreen:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    invoke-virtual {v0}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->getValue()I

    move-result v0

    return v0
.end method

.method public static isScreenOff()Z
    .registers 2

    .line 44
    sget-object v0, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->mScreen:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    sget-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->OFF:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static updateInfo(Landroid/content/Intent;)Z
    .registers 6
    .param p0, "intent"    # Landroid/content/Intent;

    .line 12
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 13
    return v0

    .line 16
    :cond_4
    sget-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 17
    .local v1, "screen":Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    const/4 v4, 0x1

    sparse-switch v3, :sswitch_data_50

    :cond_12
    goto :goto_31

    :sswitch_13
    const-string v3, "android.intent.action.USER_PRESENT"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    const/4 v2, 0x2

    goto :goto_32

    :sswitch_1d
    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    move v2, v0

    goto :goto_32

    :sswitch_27
    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    move v2, v4

    goto :goto_32

    :goto_31
    const/4 v2, -0x1

    :goto_32
    packed-switch v2, :pswitch_data_5e

    .line 28
    sget-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->UNKNOWN:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    goto :goto_41

    .line 25
    :pswitch_38
    sget-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->USER_UNLOCK:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 26
    goto :goto_41

    .line 22
    :pswitch_3b
    sget-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->OFF:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 23
    goto :goto_41

    .line 19
    :pswitch_3e
    sget-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->ON:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 20
    nop

    .line 32
    :goto_41
    invoke-virtual {v1}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;->getValue()I

    move-result v2

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->getScreen()I

    move-result v3

    if-eq v2, v3, :cond_4c

    move v0, v4

    .line 34
    .local v0, "isChanged":Z
    :cond_4c
    sput-object v1, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->mScreen:Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper$ScreenStatus;

    .line 36
    return v0

    nop

    :sswitch_data_50
    .sparse-switch
        -0x7ed8ea7f -> :sswitch_27
        -0x56ac2893 -> :sswitch_1d
        0x311a1d6c -> :sswitch_13
    .end sparse-switch

    :pswitch_data_5e
    .packed-switch 0x0
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
    .end packed-switch
.end method
