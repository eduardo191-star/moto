.class public interface abstract Lcom/android/internal/telephony/domainselection/DomainSelectionResolver$DomainSelectionControllerFactory;
.super Ljava/lang/Object;
.source "DomainSelectionResolver.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/domainselection/DomainSelectionResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DomainSelectionControllerFactory"
.end annotation


# virtual methods
.method public abstract blacklist create(Landroid/content/Context;)Lcom/android/internal/telephony/domainselection/DomainSelectionController;
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
.end method
