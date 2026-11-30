.class public final synthetic Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

.field public final synthetic f$1:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

.field public final synthetic f$2:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

.field public final synthetic f$3:Z

.field public final synthetic f$4:[B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    iput-boolean p4, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$3:Z

    iput-object p5, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$4:[B

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    iget-boolean v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$3:Z

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$$ExternalSyntheticLambda0;->f$4:[B

    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->$r8$lambda$CHA5C9EV3UtjH5ccUC6Z-LlqQY8(Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;Z[B)V

    return-void
.end method
