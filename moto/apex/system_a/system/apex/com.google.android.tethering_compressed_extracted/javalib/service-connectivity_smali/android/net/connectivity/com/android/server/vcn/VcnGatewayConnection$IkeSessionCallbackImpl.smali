.class Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;
.super Ljava/lang/Object;
.source "VcnGatewayConnection.java"

# interfaces
.implements Landroid/net/ipsec/ike/IkeSessionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IkeSessionCallbackImpl"
.end annotation


# instance fields
.field private final mToken:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V
    .registers 3

    .line 2474
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2475
    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    return-void
.end method


# virtual methods
.method public onClosed()V
    .registers 4

    .line 2486
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IkeClosed for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2487
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msessionClosed(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V

    return-void
.end method

.method public onClosedExceptionally(Landroid/net/ipsec/ike/exceptions/IkeException;)V
    .registers 5

    .line 2492
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IkeClosedExceptionally for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2493
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msessionClosed(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V

    return-void
.end method

.method public onError(Landroid/net/ipsec/ike/exceptions/IkeProtocolException;)V
    .registers 5

    .line 2498
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IkeError for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onIkeSessionConnectionInfoChanged(Landroid/net/ipsec/ike/IkeSessionConnectionInfo;)V
    .registers 5

    .line 2505
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onIkeSessionConnectionInfoChanged for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2506
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mikeConnectionInfoChanged(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    return-void
.end method

.method public onOpened(Landroid/net/ipsec/ike/IkeSessionConfiguration;)V
    .registers 5

    .line 2480
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IkeOpened for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2481
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$IkeSessionCallbackImpl;->mToken:I

    invoke-virtual {p1}, Landroid/net/ipsec/ike/IkeSessionConfiguration;->getIkeSessionConnectionInfo()Landroid/net/ipsec/ike/IkeSessionConnectionInfo;

    move-result-object p1

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mikeConnectionInfoChanged(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/ipsec/ike/IkeSessionConnectionInfo;)V

    return-void
.end method
