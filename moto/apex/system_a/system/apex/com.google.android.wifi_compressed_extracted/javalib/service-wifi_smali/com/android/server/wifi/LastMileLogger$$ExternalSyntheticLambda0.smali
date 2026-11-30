.class public final synthetic Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/LastMileLogger;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:B


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/LastMileLogger;ZZB)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/LastMileLogger;

    iput-boolean p2, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$1:Z

    iput-boolean p3, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$2:Z

    iput-byte p4, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$3:B

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/LastMileLogger;

    iget-boolean v1, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$1:Z

    iget-boolean v2, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$2:Z

    iget-byte p0, p0, Lcom/android/server/wifi/LastMileLogger$$ExternalSyntheticLambda0;->f$3:B

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/LastMileLogger;->$r8$lambda$T9DF7ddq_NpchFlCTbq7NYlxqC0(Lcom/android/server/wifi/LastMileLogger;ZZB)V

    return-void
.end method
