.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;
.super Landroid/telephony/TelephonyCallback;
.source "MBrainLocalService.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$ActiveDataSubscriptionIdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ActiveDataSubscriptionIdListener"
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

    .line 1128
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    return-void
.end method


# virtual methods
.method public onActiveDataSubscriptionIdChanged(I)V
    .registers 3
    .param p1, "subId"    # I

    .line 1132
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetactiveSubId(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I

    move-result v0

    if-eq v0, p1, :cond_12

    .line 1133
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputactiveSubId(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1134
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mrecordTelephonyState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 1136
    :cond_12
    return-void
.end method
