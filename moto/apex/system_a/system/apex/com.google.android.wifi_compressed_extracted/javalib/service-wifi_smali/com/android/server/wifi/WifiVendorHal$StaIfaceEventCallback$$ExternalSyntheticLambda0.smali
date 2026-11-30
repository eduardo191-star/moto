.class public final synthetic Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IILandroid/os/Bundle;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

    iput p2, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$3:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

    iget v1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$2:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;->f$3:Landroid/os/Bundle;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->$r8$lambda$QbJ9qnvC7i63CDReYTeIU73eGJk(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IILandroid/os/Bundle;)V

    return-void
.end method
