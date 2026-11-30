.class public final synthetic Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;II)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

    iput p2, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

    iget v1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;->f$1:I

    iget p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->$r8$lambda$osn_UFzsE1NL-qUR6TrFOIA11iM(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;II)V

    return-void
.end method
