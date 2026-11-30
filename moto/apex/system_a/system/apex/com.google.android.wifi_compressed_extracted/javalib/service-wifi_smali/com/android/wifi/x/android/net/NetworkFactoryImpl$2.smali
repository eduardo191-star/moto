.class Lcom/android/wifi/x/android/net/NetworkFactoryImpl$2;
.super Landroid/net/NetworkProvider;
.source "NetworkFactoryImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/android/net/NetworkFactoryImpl;Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V
    .registers 5

    .line 157
    iput-object p1, p0, Lcom/android/wifi/x/android/net/NetworkFactoryImpl$2;->this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;

    invoke-direct {p0, p2, p3, p4}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onNetworkRequestWithdrawn(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 166
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactoryImpl$2;->this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;

    invoke-static {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactoryImpl;->-$$Nest$mhandleRemoveRequest(Lcom/android/wifi/x/android/net/NetworkFactoryImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public onNetworkRequested(Landroid/net/NetworkRequest;II)V
    .registers 4

    .line 161
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactoryImpl$2;->this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;

    invoke-static {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactoryImpl;->-$$Nest$mhandleAddRequest(Lcom/android/wifi/x/android/net/NetworkFactoryImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method
