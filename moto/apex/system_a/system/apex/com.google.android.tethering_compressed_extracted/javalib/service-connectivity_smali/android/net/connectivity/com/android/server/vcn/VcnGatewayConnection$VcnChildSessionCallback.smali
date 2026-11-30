.class public Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;
.super Ljava/lang/Object;
.source "VcnGatewayConnection.java"

# interfaces
.implements Landroid/net/ipsec/ike/ChildSessionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VcnChildSessionCallback"
.end annotation


# instance fields
.field private mIsChildOpened:Z

.field private final mIsOpportunistic:Z

.field private final mToken:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V
    .registers 4

    const/4 v0, 0x0

    .line 2519
    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;IZ)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;IZ)V
    .registers 4

    .line 2536
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2516
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsChildOpened:Z

    .line 2537
    iput p2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    .line 2538
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsOpportunistic:Z

    return-void
.end method


# virtual methods
.method public onClosed()V
    .registers 4

    .line 2562
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChildClosed for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2564
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsOpportunistic:Z

    if-eqz v0, :cond_25

    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsChildOpened:Z

    if-nez v0, :cond_25

    .line 2565
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v0, "ChildClosed for unopened opportunistic child; ignoring"

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void

    .line 2569
    :cond_25
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msessionLost(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V

    return-void
.end method

.method public onClosedExceptionally(Landroid/net/ipsec/ike/exceptions/IkeException;)V
    .registers 5

    .line 2574
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChildClosedExceptionally for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2576
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsOpportunistic:Z

    if-eqz v0, :cond_25

    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsChildOpened:Z

    if-nez v0, :cond_25

    .line 2577
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string p1, "ChildClosedExceptionally for unopened opportunistic child; ignoring"

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void

    .line 2581
    :cond_25
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msessionLost(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILjava/lang/Exception;)V

    return-void
.end method

.method public onIpSecTransformCreated(Landroid/net/IpSecTransform;I)V
    .registers 6

    .line 2586
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChildTransformCreated; Direction: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "; token "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2587
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-static {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mchildTransformCreated(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/IpSecTransform;I)V

    return-void
.end method

.method public onIpSecTransformDeleted(Landroid/net/IpSecTransform;I)V
    .registers 5

    .line 2602
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ChildTransformDeleted; Direction: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "; for token "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void
.end method

.method public onIpSecTransformsMigrated(Landroid/net/IpSecTransform;Landroid/net/IpSecTransform;)V
    .registers 6

    .line 2594
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChildTransformsMigrated; token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2595
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-static {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mmigrationCompleted(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/IpSecTransform;Landroid/net/IpSecTransform;)V

    return-void
.end method

.method onOpened(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V
    .registers 5

    .line 2544
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChildOpened for token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2546
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsOpportunistic:Z

    .line 2552
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-eqz v0, :cond_24

    .line 2547
    const-string p1, "ChildOpened for opportunistic child; suppressing event message"

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 2548
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mIsChildOpened:Z

    return-void

    .line 2552
    :cond_24
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->mToken:I

    invoke-static {v1, p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mchildOpened(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;ILandroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V

    return-void
.end method

.method public onOpened(Landroid/net/ipsec/ike/ChildSessionConfiguration;)V
    .registers 3

    .line 2557
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;-><init>(Landroid/net/ipsec/ike/ChildSessionConfiguration;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionCallback;->onOpened(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V

    return-void
.end method
