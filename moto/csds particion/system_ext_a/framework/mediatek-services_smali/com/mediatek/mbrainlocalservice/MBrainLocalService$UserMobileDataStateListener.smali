.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;
.super Landroid/telephony/TelephonyCallback;
.source "MBrainLocalService.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$UserMobileDataStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UserMobileDataStateListener"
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

    .line 1117
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    return-void
.end method


# virtual methods
.method public onUserMobileDataStateChanged(Z)V
    .registers 3
    .param p1, "enabled"    # Z

    .line 1121
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetisUserMobileDataEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z

    move-result v0

    if-eq v0, p1, :cond_12

    .line 1122
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputisUserMobileDataEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V

    .line 1123
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mrecordTelephonyState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 1125
    :cond_12
    return-void
.end method
