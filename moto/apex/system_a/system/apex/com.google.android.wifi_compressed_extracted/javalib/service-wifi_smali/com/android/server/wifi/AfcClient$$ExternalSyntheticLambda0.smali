.class public final synthetic Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda0;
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

    iput-object p1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    invoke-static {p0}, Lcom/android/server/wifi/AfcClient;->$r8$lambda$91AAUBLlJHDUmp7xtFhZj87ROOs(Lcom/android/server/wifi/AfcClient$Callback;)V

    return-void
.end method
