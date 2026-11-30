.class public final synthetic Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

.field public final synthetic f$1:Landroid/os/WorkSource;

.field public final synthetic f$10:Ljava/lang/Object;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/os/IBinder;

.field public final synthetic f$4:Landroid/os/IBinder$DeathRecipient;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/String;

.field public final synthetic f$7:Landroid/net/wifi/rtt/RangingRequest;

.field public final synthetic f$8:Landroid/net/wifi/rtt/IRttCallback;

.field public final synthetic f$9:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;ILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V
    .registers 12

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/os/WorkSource;

    iput p3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$3:Landroid/os/IBinder;

    iput-object p5, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$4:Landroid/os/IBinder$DeathRecipient;

    iput-object p6, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$6:Ljava/lang/String;

    iput-object p8, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$7:Landroid/net/wifi/rtt/RangingRequest;

    iput-object p9, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$8:Landroid/net/wifi/rtt/IRttCallback;

    iput-boolean p10, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$9:Z

    iput-object p11, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$10:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$1:Landroid/os/WorkSource;

    iget v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$3:Landroid/os/IBinder;

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$4:Landroid/os/IBinder$DeathRecipient;

    iget-object v5, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$6:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$7:Landroid/net/wifi/rtt/RangingRequest;

    iget-object v8, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$8:Landroid/net/wifi/rtt/IRttCallback;

    iget-boolean v9, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$9:Z

    iget-object v10, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;->f$10:Ljava/lang/Object;

    invoke-static/range {v0 .. v10}, Lcom/android/server/wifi/rtt/RttServiceImpl;->$r8$lambda$zCNZ33NYLxkDy2DWOAoZkmZz8CY(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;ILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V

    return-void
.end method
