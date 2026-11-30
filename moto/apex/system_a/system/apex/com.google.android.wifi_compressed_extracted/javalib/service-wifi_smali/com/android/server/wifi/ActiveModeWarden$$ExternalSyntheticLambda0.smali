.class public final synthetic Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$StatusListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ActiveModeWarden;

.field public final synthetic f$1:Lcom/android/server/wifi/WifiDiagnostics;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiDiagnostics;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/ActiveModeWarden;

    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/WifiDiagnostics;

    return-void
.end method


# virtual methods
.method public final onStatusChanged(Z)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->$r8$lambda$QCCXJEHOlFyTV-goYw1a7nc_MTQ(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiDiagnostics;Z)V

    return-void
.end method
