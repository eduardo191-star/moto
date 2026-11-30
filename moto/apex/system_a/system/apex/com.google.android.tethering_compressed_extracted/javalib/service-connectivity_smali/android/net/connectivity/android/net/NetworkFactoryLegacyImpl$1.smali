.class Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl$1;
.super Landroid/net/NetworkProvider;
.source "NetworkFactoryLegacyImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;->register(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;


# direct methods
.method constructor <init>(Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V
    .registers 5

    .line 128
    iput-object p1, p0, Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl$1;->this$0:Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;

    invoke-direct {p0, p2, p3, p4}, Landroid/net/NetworkProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onNetworkRequestWithdrawn(Landroid/net/NetworkRequest;)V
    .registers 2

    .line 137
    iget-object p0, p0, Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl$1;->this$0:Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;

    invoke-static {p0, p1}, Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;->-$$Nest$mhandleRemoveRequest(Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;Landroid/net/NetworkRequest;)V

    return-void
.end method

.method public onNetworkRequested(Landroid/net/NetworkRequest;II)V
    .registers 4

    .line 132
    iget-object p0, p0, Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl$1;->this$0:Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/android/net/NetworkFactoryLegacyImpl;->handleAddRequest(Landroid/net/NetworkRequest;II)V

    return-void
.end method
