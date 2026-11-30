.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$ProfileTabNameBundleParams;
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
    name = "ProfileTabNameBundleParams"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist PERSONAL_PROFILE_TAB:Ljava/lang/String; = "personalProfileTab"

.field public static final whitelist WORK_PROFILE_TAB:Ljava/lang/String; = "workProfileTab"
