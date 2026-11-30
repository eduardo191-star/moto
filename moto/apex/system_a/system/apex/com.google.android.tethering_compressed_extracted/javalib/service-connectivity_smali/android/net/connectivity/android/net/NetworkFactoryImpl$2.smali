.class Landroid/net/connectivity/android/net/NetworkFactoryImpl$2;
.super Landroid/net/NetworkProvider;
.source "NetworkFactoryImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/android/net/NetworkFactoryImpl;->register(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/android/net/NetworkFactoryImpl;


# direct methods
.method constructor <init>(Landroid/net/connectivity/android/net/NetworkFactoryImpl;Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V
    .registers 5

    .line 157
    iput-object p1, p0, Landroid/net/connectivity/android/net/NetworkFactoryImpl$2;->this$0:Landroid/net/connectivity/android/net/NetworkFactoryImpl;

    invoke-direct {p0, p2, p3, p4}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onNetworkRequestWithdrawn(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 166
    iget-object p0, p0, Landroid/net/connectivity/android/net/NetworkFactoryImpl$2;->this$0:Landroid/net/connectivity/android/net/NetworkFactoryImpl;

    invoke-static {p0, p1}, Landroid/net/connectivity/android/net/NetworkFactoryImpl;->-$$Nest$mhandleRemoveRequest(Landroid/net/connectivity/android/net/NetworkFactoryImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public onNetworkRequested(Landroid/net/NetworkRequest;II)V
    .registers 4

    .line 161
    iget-object p0, p0, Landroid/net/connectivity/android/net/NetworkFactoryImpl$2;->this$0:Landroid/net/connectivity/android/net/NetworkFactoryImpl;

    invoke-static {p0, p1}, Landroid/net/connectivity/android/net/NetworkFactoryImpl;->-$$Nest$mhandleAddRequest(Landroid/net/connectivity/android/net/NetworkFactoryImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method
