.class public interface abstract annotation Lcom/motorola/android/enterprise/PolicyContextInfo$PolicyContext;
.super Ljava/lang/Object;
.source "PolicyContextInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/PolicyContextInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "PolicyContext"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final PRIMARY_USER:I = 0x1

.field public static final UNDEFINED:I = 0x0

.field public static final WORK_PROFILE:I = 0x2
