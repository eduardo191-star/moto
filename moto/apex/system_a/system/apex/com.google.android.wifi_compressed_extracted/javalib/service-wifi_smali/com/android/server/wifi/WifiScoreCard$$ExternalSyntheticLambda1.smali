.class public final synthetic Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/WifiScoreCard$BlobListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiScoreCard$PerBssid;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    return-void
.end method


# virtual methods
.method public final onBlobRetrieved([B)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->$r8$lambda$4YhclPQOQrZv1ww3drlEUnyluHE(Lcom/android/server/wifi/WifiScoreCard$PerBssid;[B)V

    return-void
.end method
