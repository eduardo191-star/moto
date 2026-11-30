.class public final synthetic Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/rtt/RttServiceImpl$2;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl$2;ILjava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl$2;

    iput p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl$2;

    iget v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;->f$1:I

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$2$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$2;->$r8$lambda$q9YOYaX2IpyJHi6R9nS3azhUXjE(Lcom/android/server/wifi/rtt/RttServiceImpl$2;ILjava/util/List;)V

    return-void
.end method
