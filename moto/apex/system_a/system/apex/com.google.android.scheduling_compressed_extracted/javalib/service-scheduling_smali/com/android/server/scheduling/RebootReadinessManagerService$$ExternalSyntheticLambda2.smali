.class public final synthetic Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    return-void
.end method


# virtual methods
.method public final onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-static {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->$r8$lambda$0hNN0I-fcXaxVKvsb0ry14cZbZ4(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method
