.class public interface abstract annotation Lcom/motorola/android/enterprise/WifiCallingControlInfo$Params;
.super Ljava/lang/Object;
.source "WifiCallingControlInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/WifiCallingControlInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Params"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final ALLOW_USER_EDIT:Ljava/lang/String; = "wifi_calling_allow_user_edit"

.field public static final POLICY_STATE:Ljava/lang/String; = "wifi_calling_policy_state"

.field public static final WIFI_CALLING_STATE:Ljava/lang/String; = "wifi_calling_state"
