.class public interface abstract Lcom/android/internal/telephony/nitz/NitzStateMachineImpl$NitzSignalInputFilterPredicate;
.super Ljava/lang/Object;
.source "NitzStateMachineImpl.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/nitz/NitzStateMachineImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "NitzSignalInputFilterPredicate"
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# virtual methods
.method public abstract blacklist mustProcessNitzSignal(Lcom/android/internal/telephony/NitzSignal;Lcom/android/internal/telephony/NitzSignal;)Z
    .param p1    # Lcom/android/internal/telephony/NitzSignal;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/NitzSignal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method
