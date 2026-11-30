.class public interface abstract Lcom/android/ecm/EnhancedConfirmationManagerLocal;
.super Ljava/lang/Object;
.source "EnhancedConfirmationManagerLocal.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# virtual methods
.method public abstract addOngoingCall(Landroid/telecom/Call;)V
.end method

.method public abstract clearOngoingCalls()V
.end method

.method public abstract removeOngoingCall(Ljava/lang/String;)V
.end method
