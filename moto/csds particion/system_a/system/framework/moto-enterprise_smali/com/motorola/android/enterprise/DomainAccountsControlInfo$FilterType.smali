.class public interface abstract annotation Lcom/motorola/android/enterprise/DomainAccountsControlInfo$FilterType;
.super Ljava/lang/Object;
.source "DomainAccountsControlInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/DomainAccountsControlInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "FilterType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final ALLOW_LIST:I = 0x1

.field public static final BLOCK_LIST:I = 0x2

.field public static final NO_RESTRICTION:I = 0x3
