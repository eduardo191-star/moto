.class public interface abstract annotation Lcom/motorola/android/enterprise/AppAutoLaunchInfo$Params;
.super Ljava/lang/Object;
.source "AppAutoLaunchInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/AppAutoLaunchInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Params"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final APP_AUTO_LAUNCH_PRIMARY_LIST:Ljava/lang/String; = "appAutoLaunchPrimaryList"

.field public static final APP_AUTO_LAUNCH_WORK_LIST:Ljava/lang/String; = "appAutoLaunchWorkList"
