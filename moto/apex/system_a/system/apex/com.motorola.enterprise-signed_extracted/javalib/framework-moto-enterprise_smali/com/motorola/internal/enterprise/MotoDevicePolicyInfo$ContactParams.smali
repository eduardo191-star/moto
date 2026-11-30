.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$ContactParams;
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
    name = "ContactParams"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist DISPLAY_NAME:Ljava/lang/String; = "display_name"

.field public static final whitelist EMAIL:Ljava/lang/String; = "email"

.field public static final whitelist IS_STARRED:Ljava/lang/String; = "is_starred"

.field public static final whitelist PHONE_NUMBER:Ljava/lang/String; = "phone_number"

.field public static final whitelist PHONE_TYPE:Ljava/lang/String; = "phone_type"
