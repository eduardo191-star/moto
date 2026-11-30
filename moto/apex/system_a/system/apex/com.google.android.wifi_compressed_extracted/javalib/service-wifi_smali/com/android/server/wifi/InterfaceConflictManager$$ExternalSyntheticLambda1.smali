.class public final synthetic Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/InterfaceConflictManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/android/server/wifi/util/WaitingState;

.field public final synthetic f$4:Lcom/android/wifi/x/com/android/internal/util/State;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/InterfaceConflictManager;Ljava/lang/String;ILcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/InterfaceConflictManager;

    iput-object p2, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/wifi/util/WaitingState;

    iput-object p5, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$4:Lcom/android/wifi/x/com/android/internal/util/State;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/InterfaceConflictManager;

    iget-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$3:Lcom/android/server/wifi/util/WaitingState;

    iget-object v4, p0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;->f$4:Lcom/android/wifi/x/com/android/internal/util/State;

    move-object v5, p1

    check-cast v5, Ljava/lang/Boolean;

    invoke-static/range {v0 .. v5}, Lcom/android/server/wifi/InterfaceConflictManager;->$r8$lambda$-9xWMAMdUFfoI4UPtPcNNgLwGdE(Lcom/android/server/wifi/InterfaceConflictManager;Ljava/lang/String;ILcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;Ljava/lang/Boolean;)V

    return-void
.end method
