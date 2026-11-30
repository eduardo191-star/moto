.class public final synthetic Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/art/DexUseManagerLocal$Injector;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/art/DexUseManagerLocal$Injector;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/art/DexUseManagerLocal$Injector;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/DexUseManagerLocal$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/art/DexUseManagerLocal$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$Injector;->createScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    return-object p0
.end method
