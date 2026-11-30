.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;
.super Landroid/telephony/TelephonyCallback;
.source "MBrainLocalService.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$SignalStrengthsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SignalStrengthsListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method private constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1062
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    return-void
.end method

.method private isMobileSignalLevelChanged(I)Z
    .registers 3
    .param p1, "curMobileSignalLevel"    # I

    .line 1088
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetmobileSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I

    move-result v0

    sub-int v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private setMobileSignalStrength(I)V
    .registers 4
    .param p1, "dbm"    # I

    .line 1080
    const/16 v0, -0x96

    if-le p1, v0, :cond_c

    if-gez p1, :cond_c

    .line 1081
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmobileSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    goto :goto_13

    .line 1083
    :cond_c
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/16 v1, 0x64

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmobileSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1085
    :goto_13
    return-void
.end method


# virtual methods
.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .registers 6
    .param p1, "signalStrength"    # Landroid/telephony/SignalStrength;

    .line 1066
    if-eqz p1, :cond_2c

    .line 1067
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v0

    .line 1068
    .local v0, "curMobileSignalLevel":I
    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->isMobileSignalLevelChanged(I)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 1069
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getDbm()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->setMobileSignalStrength(I)V

    .line 1070
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getDbm()I

    move-result v2

    invoke-static {v1, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmobileSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1071
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v2

    invoke-static {v1, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmobileSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1072
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyNetworkChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZZ)V

    .line 1077
    .end local v0    # "curMobileSignalLevel":I
    :cond_2c
    return-void
.end method
