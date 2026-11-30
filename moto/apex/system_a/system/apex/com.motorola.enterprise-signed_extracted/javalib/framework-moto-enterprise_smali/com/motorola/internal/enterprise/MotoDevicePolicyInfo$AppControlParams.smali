.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$AppControlParams;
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
    name = "AppControlParams"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist CLEAR_CACHE_PRIMARY_BLOCK_LIST:Ljava/lang/String; = "clear_cache_primary_block_list"

.field public static final whitelist CLEAR_CACHE_WORK_BLOCK_LIST:Ljava/lang/String; = "clear_cache_work_block_list"

.field public static final whitelist CLEAR_DATA_PRIMARY_BLOCK_LIST:Ljava/lang/String; = "clear_data_primary_block_list"

.field public static final whitelist CLEAR_DATA_WORK_BLOCK_LIST:Ljava/lang/String; = "clear_data_work_block_list"
