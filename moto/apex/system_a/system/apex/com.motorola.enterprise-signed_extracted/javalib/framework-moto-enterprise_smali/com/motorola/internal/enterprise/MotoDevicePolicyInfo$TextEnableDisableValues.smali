.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$TextEnableDisableValues;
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
    name = "TextEnableDisableValues"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist DISABLED:I = 0x2

.field public static final whitelist ENABLED:I = 0x1

.field public static final whitelist UNSPECIFIED:I = -0x1
