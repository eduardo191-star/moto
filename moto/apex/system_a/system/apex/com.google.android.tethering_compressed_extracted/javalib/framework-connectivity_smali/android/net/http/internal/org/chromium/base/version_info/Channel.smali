.class public interface abstract annotation Landroid/net/http/internal/org/chromium/base/version_info/Channel;
.super Ljava/lang/Object;
.source "Channel.java"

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
.field public static final blacklist BETA:I = 0x3

.field public static final blacklist CANARY:I = 0x1

.field public static final blacklist DEFAULT:I = 0x0

.field public static final blacklist DEV:I = 0x2

.field public static final blacklist STABLE:I = 0x4

.field public static final blacklist UNKNOWN:I
