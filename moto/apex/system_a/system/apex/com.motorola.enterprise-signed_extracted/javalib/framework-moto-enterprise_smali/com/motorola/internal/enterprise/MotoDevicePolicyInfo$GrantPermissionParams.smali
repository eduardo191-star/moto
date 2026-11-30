.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$GrantPermissionParams;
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
    name = "GrantPermissionParams"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist CERTIFICATE:Ljava/lang/String; = "grant_permission_certificate"

.field public static final whitelist PACKAGE_NAME:Ljava/lang/String; = "grant_permission_package_name"
