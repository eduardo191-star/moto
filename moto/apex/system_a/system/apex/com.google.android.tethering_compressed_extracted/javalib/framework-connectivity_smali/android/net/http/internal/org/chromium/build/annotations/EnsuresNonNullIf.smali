.class public interface abstract annotation Landroid/net/http/internal/org/chromium/build/annotations/EnsuresNonNullIf;
.super Ljava/lang/Object;
.source "EnsuresNonNullIf.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Landroid/net/http/internal/org/chromium/build/annotations/EnsuresNonNullIf;
        result = true
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;,
        .enum Ljava/lang/annotation/ElementType;->CONSTRUCTOR:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract blacklist result()Z
.end method

.method public abstract blacklist value()[Ljava/lang/String;
.end method
