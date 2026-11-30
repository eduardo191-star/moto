.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;
.super Landroid/telephony/TelephonyCallback;
.source "MBrainLocalService.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$ServiceStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ServiceStateListener"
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

    .line 1104
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 4
    .param p1, "state"    # Landroid/telephony/ServiceState;

    .line 1108
    if-eqz p1, :cond_1c

    .line 1109
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetserviceState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eq v0, v1, :cond_1c

    .line 1110
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputserviceState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1111
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mrecordTelephonyState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 1114
    :cond_1c
    return-void
.end method
