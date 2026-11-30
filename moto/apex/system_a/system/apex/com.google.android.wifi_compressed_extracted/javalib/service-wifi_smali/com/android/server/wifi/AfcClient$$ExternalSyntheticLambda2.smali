.class public final synthetic Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/AfcClient$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/AfcClient$Callback;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    invoke-static {p0}, Lcom/android/server/wifi/AfcClient;->$r8$lambda$ijg-cMX2SU1DrWw1pONPxM-slCw(Lcom/android/server/wifi/AfcClient$Callback;)V

    return-void
.end method
