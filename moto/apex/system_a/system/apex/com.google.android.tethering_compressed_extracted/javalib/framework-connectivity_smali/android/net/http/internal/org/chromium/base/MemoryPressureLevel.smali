.class public interface abstract annotation Landroid/net/http/internal/org/chromium/base/MemoryPressureLevel;
.super Ljava/lang/Object;
.source "MemoryPressureLevel.java"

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
.field public static final blacklist CRITICAL:I = 0x2

.field public static final blacklist MAX_VALUE:I = 0x2

.field public static final blacklist MODERATE:I = 0x1

.field public static final blacklist NONE:I
