.class public interface abstract annotation Landroid/net/http/internal/org/chromium/net/CertVerifyStatusAndroid;
.super Ljava/lang/Object;
.source "CertVerifyStatusAndroid.java"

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
.field public static final blacklist EXPIRED:I = -0x3

.field public static final blacklist FAILED:I = -0x1

.field public static final blacklist INCORRECT_KEY_USAGE:I = -0x6

.field public static final blacklist NOT_YET_VALID:I = -0x4

.field public static final blacklist NO_TRUSTED_ROOT:I = -0x2

.field public static final blacklist OK:I = 0x0

.field public static final blacklist UNABLE_TO_PARSE:I = -0x5
