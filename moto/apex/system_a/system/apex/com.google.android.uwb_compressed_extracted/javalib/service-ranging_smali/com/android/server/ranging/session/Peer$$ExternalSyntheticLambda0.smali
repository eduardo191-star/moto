.class public final synthetic Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/ranging/session/Peer$TechnologyInfo;

    invoke-static {p1}, Lcom/android/server/ranging/session/Peer;->$r8$lambda$K_bjmf05HbIF9KAROMfDdYirv38(Lcom/android/server/ranging/session/Peer$TechnologyInfo;)V

    return-void
.end method
