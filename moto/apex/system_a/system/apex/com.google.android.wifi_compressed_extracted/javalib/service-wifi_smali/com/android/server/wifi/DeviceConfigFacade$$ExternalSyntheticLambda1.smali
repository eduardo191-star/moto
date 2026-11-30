.class public final synthetic Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/DeviceConfigFacade;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/DeviceConfigFacade;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/DeviceConfigFacade;

    return-void
.end method


# virtual methods
.method public final onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-static {p0, p1}, Lcom/android/server/wifi/DeviceConfigFacade;->$r8$lambda$2r-b2nFIgQCIqpaJBHoshGgnOCg(Lcom/android/server/wifi/DeviceConfigFacade;Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method
