.class Lcom/android/wifi/x/android/net/NetworkFactoryImpl$1;
.super Ljava/lang/Object;
.source "NetworkFactoryImpl.java"

# interfaces
.implements Landroid/net/NetworkProvider$NetworkOfferCallback;


# instance fields
.field final synthetic this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/android/net/NetworkFactoryImpl;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/android/wifi/x/android/net/NetworkFactoryImpl$1;->this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNetworkNeeded(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 117
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactoryImpl$1;->this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;

    invoke-static {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactoryImpl;->-$$Nest$mhandleAddRequest(Lcom/android/wifi/x/android/net/NetworkFactoryImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public onNetworkUnneeded(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 122
    iget-object p0, p0, Lcom/android/wifi/x/android/net/NetworkFactoryImpl$1;->this$0:Lcom/android/wifi/x/android/net/NetworkFactoryImpl;

    invoke-static {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactoryImpl;->-$$Nest$mhandleRemoveRequest(Lcom/android/wifi/x/android/net/NetworkFactoryImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method
