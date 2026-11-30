.class public interface abstract annotation Lcom/motorola/android/enterprise/GrantPermissionInfo$Params;
.super Ljava/lang/Object;
.source "GrantPermissionInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/GrantPermissionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Params"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final CERTIFICATE:Ljava/lang/String; = "grant_permission_certificate"

.field public static final PACKAGE_NAME:Ljava/lang/String; = "grant_permission_package_name"
