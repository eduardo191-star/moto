.class public final synthetic Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

.field public final synthetic f$1:Landroid/os/WorkSource;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/WorkSource;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/WorkSource;

    invoke-static {v0, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->$r8$lambda$L14BX-MwaEGqN8JFBaZN4X5N9fk(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;)V

    return-void
.end method
