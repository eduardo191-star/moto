.class Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;
.super Ljava/lang/Object;
.source "WifiNative.java"

# interfaces
.implements Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;


# instance fields
.field private final mSelfRecoveryInterfaceName:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/WifiNative;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNative;)V
    .registers 3

    .line 1153
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1155
    invoke-static {p1}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiNative;)Landroid/net/wifi/WifiContext;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f08000c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->mSelfRecoveryInterfaceName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;-><init>(Lcom/android/server/wifi/WifiNative;)V

    return-void
.end method


# virtual methods
.method public interfaceAdded(Ljava/lang/String;)V
    .registers 4

    .line 1179
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->mSelfRecoveryInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1182
    :cond_9
    const-string v0, "Received interfaceAdded, iface="

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "InterfaceObserverInternal"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmInterfaceListener(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 1184
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmInterfaceListener(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;->onInterfaceAdded(Ljava/lang/String;)V

    return-void

    .line 1186
    :cond_26
    const-string p0, "Received interfaceAdded, interfaceListener=null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public interfaceLinkStateChanged(Ljava/lang/String;Z)V
    .registers 5

    .line 1160
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->mSelfRecoveryInterfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1163
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received interfaceLinkStateChanged, iface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " up="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InterfaceObserverInternal"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1165
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmInterfaceListener(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 1166
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;->this$0:Lcom/android/server/wifi/WifiNative;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative;->-$$Nest$fgetmInterfaceListener(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;->onInterfaceLinkStateChanged(Ljava/lang/String;Z)V

    return-void

    .line 1168
    :cond_36
    const-string p0, "Received interfaceLinkStateChanged, interfaceListener=null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public interfaceStatusChanged(Ljava/lang/String;Z)V
    .registers 3

    .line 0
    return-void
.end method
