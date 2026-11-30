.class public final synthetic Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;

    invoke-interface {p0}, Landroid/net/wifi/nl80211/WifiNl80211Manager$PnoScanRequestCallback;->onPnoRequestSucceeded()V

    return-void
.end method
