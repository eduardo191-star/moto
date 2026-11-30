.class public final synthetic Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

.field public final synthetic f$1:Lcom/android/server/wifi/NetworkUpdateResult;

.field public final synthetic f$2:Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    iput-object p2, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/NetworkUpdateResult;

    iput-object p3, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    iget-object v1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/NetworkUpdateResult;

    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->$r8$lambda$-aHrGIfJbotqGG_5ks-J2gc_u78(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;)V

    return-void
.end method
