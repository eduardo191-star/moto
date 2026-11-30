.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;
.super Landroid/media/MediaRouter$Callback;
.source "MBrainLocalService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerMediaRouter()V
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

    .line 567
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/media/MediaRouter$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRouteAdded(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 4
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 571
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mupdateRouteInfo(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Landroid/media/MediaRouter$RouteInfo;)V

    .line 572
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAudioRouteChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 573
    return-void
.end method

.method public onRouteChanged(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 4
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 578
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mupdateRouteInfo(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Landroid/media/MediaRouter$RouteInfo;)V

    .line 579
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAudioRouteChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 580
    return-void
.end method

.method public onRouteGrouped(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;Landroid/media/MediaRouter$RouteGroup;I)V
    .registers 5
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;
    .param p3, "group"    # Landroid/media/MediaRouter$RouteGroup;
    .param p4, "index"    # I

    .line 585
    return-void
.end method

.method public onRoutePresentationDisplayChanged(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 3
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 589
    return-void
.end method

.method public onRouteRemoved(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 3
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 594
    return-void
.end method

.method public onRouteSelected(Landroid/media/MediaRouter;ILandroid/media/MediaRouter$RouteInfo;)V
    .registers 5
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "type"    # I
    .param p3, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 599
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mupdateRouteInfo(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Landroid/media/MediaRouter$RouteInfo;)V

    .line 600
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAudioRouteChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 601
    return-void
.end method

.method public onRouteUngrouped(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;Landroid/media/MediaRouter$RouteGroup;)V
    .registers 4
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;
    .param p3, "group"    # Landroid/media/MediaRouter$RouteGroup;

    .line 606
    return-void
.end method

.method public onRouteUnselected(Landroid/media/MediaRouter;ILandroid/media/MediaRouter$RouteInfo;)V
    .registers 4
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "type"    # I
    .param p3, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 611
    return-void
.end method

.method public onRouteVolumeChanged(Landroid/media/MediaRouter;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 4
    .param p1, "router"    # Landroid/media/MediaRouter;
    .param p2, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 616
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mupdateRouteInfo(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Landroid/media/MediaRouter$RouteInfo;)V

    .line 617
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyAudioRouteChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 618
    return-void
.end method
