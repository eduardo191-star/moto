.class Lcom/mediatek/bt/BluetoothAppAcceptList$1;
.super Ljava/lang/Object;
.source "BluetoothAppAcceptList.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/bt/BluetoothAppAcceptList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/bt/BluetoothAppAcceptList;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/bt/BluetoothAppAcceptList;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/bt/BluetoothAppAcceptList;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/mediatek/bt/BluetoothAppAcceptList$1;->this$0:Lcom/mediatek/bt/BluetoothAppAcceptList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 156
    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    .line 158
    .local v0, "name":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceConnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothAppAcceptList"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v1, p0, Lcom/mediatek/bt/BluetoothAppAcceptList$1;->this$0:Lcom/mediatek/bt/BluetoothAppAcceptList;

    invoke-static {p2}, Lcom/mediatek/bt/IBtAppAcceptList$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/bt/IBtAppAcceptList;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/bt/BluetoothAppAcceptList;->-$$Nest$fputmService(Lcom/mediatek/bt/BluetoothAppAcceptList;Lcom/mediatek/bt/IBtAppAcceptList;)V

    .line 162
    iget-object v1, p0, Lcom/mediatek/bt/BluetoothAppAcceptList$1;->this$0:Lcom/mediatek/bt/BluetoothAppAcceptList;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/mediatek/bt/BluetoothAppAcceptList;->-$$Nest$fputmBound(Lcom/mediatek/bt/BluetoothAppAcceptList;Z)V

    .line 163
    return-void
.end method

.method public whitelist onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5
    .param p1, "componentName"    # Landroid/content/ComponentName;

    .line 167
    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    .line 169
    .local v0, "name":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceDisconnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BluetoothAppAcceptList"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v1, p0, Lcom/mediatek/bt/BluetoothAppAcceptList$1;->this$0:Lcom/mediatek/bt/BluetoothAppAcceptList;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/mediatek/bt/BluetoothAppAcceptList;->-$$Nest$fputmService(Lcom/mediatek/bt/BluetoothAppAcceptList;Lcom/mediatek/bt/IBtAppAcceptList;)V

    .line 173
    iget-object v1, p0, Lcom/mediatek/bt/BluetoothAppAcceptList$1;->this$0:Lcom/mediatek/bt/BluetoothAppAcceptList;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/mediatek/bt/BluetoothAppAcceptList;->-$$Nest$fputmBound(Lcom/mediatek/bt/BluetoothAppAcceptList;Z)V

    .line 174
    return-void
.end method
