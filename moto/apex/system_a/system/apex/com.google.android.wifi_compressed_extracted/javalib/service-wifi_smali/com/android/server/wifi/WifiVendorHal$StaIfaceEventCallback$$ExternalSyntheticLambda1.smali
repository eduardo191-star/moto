.class public final synthetic Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:J

.field public final synthetic f$4:I

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IIJII)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

    iput p2, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$2:I

    iput-wide p4, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$3:J

    iput p6, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$4:I

    iput p7, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

    iget v1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$1:I

    iget v2, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$2:I

    iget-wide v3, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$3:J

    iget v5, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$4:I

    iget v6, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;->f$5:I

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->$r8$lambda$qpFqYzfuid7KYI_ee7D1PC4XpHA(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IIJII)V

    return-void
.end method
