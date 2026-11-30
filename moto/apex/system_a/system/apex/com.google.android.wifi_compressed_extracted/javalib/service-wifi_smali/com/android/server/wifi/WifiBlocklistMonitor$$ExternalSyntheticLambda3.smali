.class public final synthetic Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/io/PrintWriter;


# direct methods
.method public synthetic constructor <init>(Ljava/io/PrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda3;->f$0:Ljava/io/PrintWriter;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda3;->f$0:Ljava/io/PrintWriter;

    check-cast p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->$r8$lambda$VCrpNaqbTWxLypEfJdMlxiuOjy8(Ljava/io/PrintWriter;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)V

    return-void
.end method
