.class public interface abstract annotation Lcom/motorola/android/enterprise/DisplayAndTextInfo$TextEnableDisableValues;
.super Ljava/lang/Object;
.source "DisplayAndTextInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/DisplayAndTextInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "TextEnableDisableValues"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final DISABLED:I = 0x2

.field public static final ENABLED:I = 0x1

.field public static final UNSPECIFIED:I = -0x1
