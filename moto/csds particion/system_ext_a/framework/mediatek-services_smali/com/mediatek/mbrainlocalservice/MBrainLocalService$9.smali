.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "MBrainLocalService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerWifiCellularListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 970
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method private resetMobileSignal()V
    .registers 3

    .line 983
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/16 v1, 0x64

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmobileSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 984
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmobileSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 985
    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 5
    .param p1, "network"    # Landroid/net/Network;

    .line 973
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmIsCellularNetwork(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V

    .line 974
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyNetworkChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZZ)V

    .line 975
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 4
    .param p1, "network"    # Landroid/net/Network;

    .line 978
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputmIsCellularNetwork(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V

    .line 979
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->resetMobileSignal()V

    .line 980
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, v1, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyNetworkChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZZ)V

    .line 981
    return-void
.end method
