.class public final synthetic Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

.field public final synthetic f$1:Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

    iput-object p2, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->$r8$lambda$7LW1Q4QJKsPzfoAYy0Gtui9HwAM(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V

    return-void
.end method
