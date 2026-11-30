.class public interface abstract annotation Lcom/motorola/android/enterprise/BtProfileInfo$Profiles;
.super Ljava/lang/Object;
.source "BtProfileInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/BtProfileInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Profiles"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final A2DP:I = 0x2

.field public static final A2DP_SINK:I = 0xb

.field public static final AVRCP:I = 0xd

.field public static final AVRCP_CONTROLLER:I = 0xc

.field public static final BA_TRANSMITTER:I = 0x17

.field public static final GATT:I = 0x7

.field public static final HEADSET:I = 0x1

.field public static final HEADSET_CLIENT:I = 0x10

.field public static final HEARING_AID:I = 0x15

.field public static final HID_DEVICE:I = 0x13

.field public static final HID_HOST:I = 0x4

.field public static final MAP:I = 0x9

.field public static final MAP_CLIENT:I = 0x12

.field public static final OPP:I = 0x14

.field public static final PAN:I = 0x5

.field public static final PBAP:I = 0x6

.field public static final PBAP_CLIENT:I = 0x11

.field public static final SAP:I = 0xa
