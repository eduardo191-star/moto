.class public interface abstract annotation Landroid/net/http/internal/javax/annotation/Nonnegative;
.super Ljava/lang/Object;
.source "Nonnegative.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Landroid/net/http/internal/javax/annotation/meta/TypeQualifier;
    applicableTo = Ljava/lang/Number;
.end annotation

.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Landroid/net/http/internal/javax/annotation/Nonnegative;
        when = .enum Landroid/net/http/internal/javax/annotation/meta/When;->ALWAYS:Landroid/net/http/internal/javax/annotation/meta/When;
    .end subannotation
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/javax/annotation/Nonnegative$Checker;
    }
.end annotation

.annotation runtime Ljava/lang/annotation/Documented;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# virtual methods
.method public abstract blacklist when()Landroid/net/http/internal/javax/annotation/meta/When;
.end method
