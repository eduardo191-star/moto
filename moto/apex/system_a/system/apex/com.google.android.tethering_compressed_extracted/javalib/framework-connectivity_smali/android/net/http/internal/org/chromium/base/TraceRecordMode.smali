.class public interface abstract annotation Landroid/net/http/internal/org/chromium/base/TraceRecordMode;
.super Ljava/lang/Object;
.source "TraceRecordMode.java"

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
.field public static final blacklist ECHO_TO_CONSOLE:I = 0x3

.field public static final blacklist RECORD_AS_MUCH_AS_POSSIBLE:I = 0x2

.field public static final blacklist RECORD_CONTINUOUSLY:I = 0x1

.field public static final blacklist RECORD_UNTIL_FULL:I
