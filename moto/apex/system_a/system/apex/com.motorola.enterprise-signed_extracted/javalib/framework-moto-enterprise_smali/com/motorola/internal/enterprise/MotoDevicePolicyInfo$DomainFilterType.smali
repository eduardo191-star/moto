.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$DomainFilterType;
.super Ljava/lang/Object;
.source "MotoDevicePolicyInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "DomainFilterType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist ALLOW_LIST:I = 0x1

.field public static final whitelist BLOCK_LIST:I = 0x2

.field public static final whitelist NO_RESTRICTIONS:I = 0x3
