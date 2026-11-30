.class Lcom/mediatek/server/audio/BtHelperExt$1;
.super Ljava/lang/Object;
.source "BtHelperExt.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/audio/BtHelperExt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/audio/BtHelperExt;


# direct methods
.method constructor <init>(Lcom/mediatek/server/audio/BtHelperExt;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/server/audio/BtHelperExt;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 638
    iput-object p1, p0, Lcom/mediatek/server/audio/BtHelperExt$1;->this$0:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 5
    .param p1, "profile"    # I
    .param p2, "proxy"    # Landroid/bluetooth/BluetoothProfile;

    .line 641
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_29

    .line 642
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BLE CALL CONTROL Profile Connected, proxy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.BtHelperExt"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt$1;->this$0:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-static {v0}, Lcom/mediatek/server/audio/BtHelperExt;->-$$Nest$fgetmDeviceBrokerExt(Lcom/mediatek/server/audio/BtHelperExt;)Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    move-result-object v0

    move-object v1, p2

    check-cast v1, Lcom/mediatek/bt/BluetoothLeCallControl;

    invoke-virtual {v0, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postBtTbsProfileConnected(Landroid/bluetooth/BluetoothProfile;)V

    goto :goto_39

    .line 644
    :cond_29
    const/16 v0, 0x16

    if-ne p1, v0, :cond_39

    .line 645
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt$1;->this$0:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-static {v0}, Lcom/mediatek/server/audio/BtHelperExt;->-$$Nest$fgetmDeviceBrokerExt(Lcom/mediatek/server/audio/BtHelperExt;)Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    move-result-object v0

    move-object v1, p2

    check-cast v1, Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v0, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postBtLEProfileConnected(Landroid/bluetooth/BluetoothProfile;)V

    .line 648
    :cond_39
    :goto_39
    return-void
.end method

.method public onServiceDisconnected(I)V
    .registers 4
    .param p1, "profile"    # I

    .line 650
    const/16 v0, 0x1b

    if-ne p1, v0, :cond_14

    .line 651
    const-string v0, "AS.BtHelperExt"

    const-string v1, "BLE CALL CONTROL Profile Disconnected"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt$1;->this$0:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-static {v0}, Lcom/mediatek/server/audio/BtHelperExt;->-$$Nest$fgetmDeviceBrokerExt(Lcom/mediatek/server/audio/BtHelperExt;)Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postBtTbsProfileDisconnected()V

    .line 654
    :cond_14
    return-void
.end method
