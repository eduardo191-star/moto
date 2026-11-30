.class public final synthetic Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/AfcClient$Callback;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/AfcClient$Callback;Ljava/lang/Exception;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    iput-object p2, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/wifi/AfcClient$Callback;

    iget-object p0, p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Exception;

    invoke-static {v0, p0}, Lcom/android/server/wifi/AfcClient;->$r8$lambda$0Y4Ob2d_kBQNxtn5ZPvKjJTEOLE(Lcom/android/server/wifi/AfcClient$Callback;Ljava/lang/Exception;)V

    return-void
.end method
