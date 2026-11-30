.class public interface abstract annotation Lcom/motorola/android/enterprise/ProvisioningInfo$Type;
.super Ljava/lang/Object;
.source "ProvisioningInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/ProvisioningInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Type"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final BYOD:I = 0x3

.field public static final COPE:I = 0x2

.field public static final DO:I = 0x1

.field public static final NOT_PROVISIONED:I
