.class public interface abstract annotation Lcom/motorola/internal/enterprise/license/LicenseInfo$Feature;
.super Ljava/lang/Object;
.source "LicenseInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/license/LicenseInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Feature"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/internal/enterprise/license/LicenseInfo$Feature$Debug;,
        Lcom/motorola/internal/enterprise/license/LicenseInfo$Feature$System;,
        Lcom/motorola/internal/enterprise/license/LicenseInfo$Feature$ReadyFor;,
        Lcom/motorola/internal/enterprise/license/LicenseInfo$Feature$Customization;,
        Lcom/motorola/internal/enterprise/license/LicenseInfo$Feature$Connectivity;
    }
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist REMOTE_CONTROL:Ljava/lang/String; = "remote_control"

.field public static final whitelist SOFTWARE_UPDATE_CONTROL:Ljava/lang/String; = "software_update_control"
