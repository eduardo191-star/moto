.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;
.super Landroid/telephony/TelephonyCallback;
.source "MBrainLocalService.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$DataConnectionStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DataConnectionStateListener"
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

    .line 1092
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    return-void
.end method


# virtual methods
.method public onDataConnectionStateChanged(II)V
    .registers 4
    .param p1, "state"    # I
    .param p2, "networkType"    # I

    .line 1096
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetdataConnectionState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I

    move-result v0

    if-eq v0, p1, :cond_12

    .line 1097
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputdataConnectionState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1099
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mrecordTelephonyState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 1101
    :cond_12
    return-void
.end method
