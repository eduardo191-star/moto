.class public final synthetic Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Ljava/util/List;


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda1;->f$0:Ljava/util/List;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Integer;

    .line 4
    .line 5
    check-cast p2, Ljava/util/List;

    .line 6
    .line 7
    new-instance v0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 11
    .line 12
    .line 13
    iput-object p0, v0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 14
    .line 15
    iput-object p1, v0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Object;

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 18
    .line 19
    .line 20
    invoke-interface {p2, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method
