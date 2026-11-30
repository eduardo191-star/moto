.class public final synthetic Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

.field public final synthetic f$1:Landroid/os/HandlerThread;

.field public final synthetic f$2:Lcom/android/server/wifi/aware/WifiAwareMetrics;

.field public final synthetic f$3:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field public final synthetic f$4:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

.field public final synthetic f$5:Lcom/android/server/wifi/util/NetdWrapper;

.field public final synthetic f$6:Lcom/android/server/wifi/InterfaceConflictManager;

.field public final synthetic f$7:Lcom/android/server/wifi/WifiLockManager;

.field public final synthetic f$8:Lcom/android/server/wifi/WifiSettingsConfigStore;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$1:Landroid/os/HandlerThread;

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iput-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iput-object p5, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    iput-object p6, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$5:Lcom/android/server/wifi/util/NetdWrapper;

    iput-object p7, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$6:Lcom/android/server/wifi/InterfaceConflictManager;

    iput-object p8, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$7:Lcom/android/server/wifi/WifiLockManager;

    iput-object p9, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$8:Lcom/android/server/wifi/WifiSettingsConfigStore;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$1:Landroid/os/HandlerThread;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/aware/WifiAwareMetrics;

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$5:Lcom/android/server/wifi/util/NetdWrapper;

    iget-object v6, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$6:Lcom/android/server/wifi/InterfaceConflictManager;

    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$7:Lcom/android/server/wifi/WifiLockManager;

    iget-object v8, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;->f$8:Lcom/android/server/wifi/WifiSettingsConfigStore;

    invoke-static/range {v0 .. v8}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->$r8$lambda$ycFDXfogN_pkKjVqmwwx2vNnW78(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    return-void
.end method
