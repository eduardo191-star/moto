.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$ProfileTabNameLauncherExtra;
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
    name = "ProfileTabNameLauncherExtra"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist PERSONAL_PROFILE_TAB:Ljava/lang/String; = "personal_profile_name"

.field public static final whitelist WORK_PROFILE_TAB:Ljava/lang/String; = "work_profile_name"
