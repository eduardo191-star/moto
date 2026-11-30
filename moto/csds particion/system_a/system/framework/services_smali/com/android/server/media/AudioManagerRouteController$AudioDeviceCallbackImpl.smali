.class Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl;
.super Landroid/media/AudioDeviceCallback;
.source "AudioManagerRouteController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/media/AudioManagerRouteController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioDeviceCallbackImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/media/AudioManagerRouteController;


# direct methods
.method private constructor <init>(Lcom/android/server/media/AudioManagerRouteController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 569
    iput-object p1, p0, Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl;->this$0:Lcom/android/server/media/AudioManagerRouteController;

    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/media/AudioManagerRouteController;Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl;-><init>(Lcom/android/server/media/AudioManagerRouteController;)V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .registers 7
    .param p1, "addedDevices"    # [Landroid/media/AudioDeviceInfo;
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.MODIFY_AUDIO_ROUTING"
    .end annotation

    .line 573
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    nop

    if-ge v1, v0, :cond_2e

    aget-object v2, p1, v1

    .line 574
    .local v2, "deviceInfo":Landroid/media/AudioDeviceInfo;
    invoke-static {}, Lcom/android/server/media/AudioManagerRouteController;->-$$Nest$sfgetAUDIO_DEVICE_INFO_TYPE_TO_ROUTE_INFO()Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 579
    iget-object v0, p0, Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl;->this$0:Lcom/android/server/media/AudioManagerRouteController;

    invoke-static {v0}, Lcom/android/server/media/AudioManagerRouteController;->-$$Nest$fgetmAudioManager(Lcom/android/server/media/AudioManagerRouteController;)Landroid/media/AudioManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl;->this$0:Lcom/android/server/media/AudioManagerRouteController;

    invoke-static {v1}, Lcom/android/server/media/AudioManagerRouteController;->-$$Nest$fgetmStrategyForMedia(Lcom/android/server/media/AudioManagerRouteController;)Landroid/media/audiopolicy/AudioProductStrategy;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->removePreferredDeviceForStrategy(Landroid/media/audiopolicy/AudioProductStrategy;)Z

    .line 580
    iget-object v0, p0, Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl;->this$0:Lcom/android/server/media/AudioManagerRouteController;

    invoke-static {v0}, Lcom/android/server/media/AudioManagerRouteController;->-$$Nest$mrebuildAvailableRoutesAndNotify(Lcom/android/server/media/AudioManagerRouteController;)V

    .line 581
    goto :goto_2e

    .line 574
    :cond_2a
    nop

    .line 573
    .end local v2    # "deviceInfo":Landroid/media/AudioDeviceInfo;
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 584
    :cond_2e
    :goto_2e
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .registers 7
    .param p1, "removedDevices"    # [Landroid/media/AudioDeviceInfo;
    .annotation build Landroid/annotation/RequiresPermission;
        anyOf = {
            "android.permission.MODIFY_AUDIO_ROUTING",
            "android.permission.QUERY_AUDIO_STATE"
        }
    .end annotation

    .line 593
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    nop

    if-ge v1, v0, :cond_1f

    aget-object v2, p1, v1

    .line 594
    .local v2, "deviceInfo":Landroid/media/AudioDeviceInfo;
    invoke-static {}, Lcom/android/server/media/AudioManagerRouteController;->-$$Nest$sfgetAUDIO_DEVICE_INFO_TYPE_TO_ROUTE_INFO()Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 595
    iget-object v0, p0, Lcom/android/server/media/AudioManagerRouteController$AudioDeviceCallbackImpl;->this$0:Lcom/android/server/media/AudioManagerRouteController;

    invoke-static {v0}, Lcom/android/server/media/AudioManagerRouteController;->-$$Nest$mrebuildAvailableRoutesAndNotify(Lcom/android/server/media/AudioManagerRouteController;)V

    .line 596
    goto :goto_1f

    .line 594
    :cond_1b
    nop

    .line 593
    .end local v2    # "deviceInfo":Landroid/media/AudioDeviceInfo;
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 599
    :cond_1f
    :goto_1f
    return-void
.end method
