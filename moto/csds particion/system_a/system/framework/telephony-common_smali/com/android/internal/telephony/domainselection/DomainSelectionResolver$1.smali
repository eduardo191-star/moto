.class Lcom/android/internal/telephony/domainselection/DomainSelectionResolver$1;
.super Ljava/lang/Object;
.source "DomainSelectionResolver.java"

# interfaces
.implements Lcom/android/internal/telephony/domainselection/DomainSelectionResolver$DomainSelectionControllerFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/domainselection/DomainSelectionResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionResolver;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/domainselection/DomainSelectionResolver;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionResolver$1;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist create(Landroid/content/Context;)Lcom/android/internal/telephony/domainselection/DomainSelectionController;
    .registers 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 111
    new-instance p0, Lcom/android/internal/telephony/domainselection/DomainSelectionController;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionController;-><init>(Landroid/content/Context;)V

    return-object p0
.end method
