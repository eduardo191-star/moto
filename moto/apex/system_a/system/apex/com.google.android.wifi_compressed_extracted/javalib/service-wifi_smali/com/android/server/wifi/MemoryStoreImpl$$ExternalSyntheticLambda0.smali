.class public final synthetic Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/MemoryStoreImpl;->$r8$lambda$34iMBopTVNqawxBglQaxFdtQY8Y(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Status;)V

    return-void
.end method
