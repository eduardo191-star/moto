.class public interface abstract annotation Landroid/net/http/internal/org/chromium/net/ConnectionCost;
.super Ljava/lang/Object;
.source "ConnectionCost.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE_USE:Ljava/lang/annotation/ElementType;
    }
.end annotation


# static fields
.field public static final blacklist LAST:I = 0x3

.field public static final blacklist METERED:I = 0x2

.field public static final blacklist UNKNOWN:I = 0x0

.field public static final blacklist UNMETERED:I = 0x1
