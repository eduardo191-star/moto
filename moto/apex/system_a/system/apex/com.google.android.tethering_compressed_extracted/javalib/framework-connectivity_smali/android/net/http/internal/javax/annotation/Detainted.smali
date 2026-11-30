.class public interface abstract annotation Landroid/net/http/internal/javax/annotation/Detainted;
.super Ljava/lang/Object;
.source "Detainted.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Landroid/net/http/internal/javax/annotation/Untainted;
    when = .enum Landroid/net/http/internal/javax/annotation/meta/When;->ALWAYS:Landroid/net/http/internal/javax/annotation/meta/When;
.end annotation

.annotation runtime Ljava/lang/annotation/Documented;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation
