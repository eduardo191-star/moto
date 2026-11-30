.class abstract Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Stub;
.source "SupplicantStaIfaceCallbackHidlImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mCurrentSsid:Ljava/lang/String;

.field private final mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

.field private mStateBeforeDisconnect:I

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    const-class v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 7

    .line 73
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Stub;-><init>()V

    const/4 v0, 0x2

    .line 64
    iput v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 74
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    .line 75
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 76
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    .line 77
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 78
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    return-void
.end method

.method private addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V
    .registers 6

    .line 145
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p3, :cond_1a

    .line 146
    :try_start_5
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_1a

    .line 147
    :cond_c
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->parseAnqpElement(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 149
    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :catchall_16
    move-exception p0

    goto :goto_1c

    .line 151
    :cond_18
    :goto_18
    monitor-exit v0

    return-void

    .line 146
    :cond_1a
    :goto_1a
    monitor-exit v0

    return-void

    .line 151
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_16

    throw p0
.end method

.method private halToFrameworkMboAssocDisallowedReasonCode(B)B
    .registers 2

    if-eqz p1, :cond_1a

    const/4 p0, 0x1

    if-eq p1, p0, :cond_19

    const/4 p0, 0x2

    if-eq p1, p0, :cond_19

    const/4 p0, 0x3

    if-eq p1, p0, :cond_19

    const/4 p0, 0x4

    if-eq p1, p0, :cond_19

    const/4 p0, 0x5

    if-eq p1, p0, :cond_19

    .line 512
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid MboAssocDisallowedReasonCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_19
    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkReasonCode(I)I
    .registers 2

    packed-switch p1, :pswitch_data_c0

    packed-switch p1, :pswitch_data_112

    .line 642
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid reason code received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_f
    const/16 p0, 0x42

    return p0

    :pswitch_12
    const/16 p0, 0x41

    return p0

    :pswitch_15
    const/16 p0, 0x40

    return p0

    :pswitch_18
    const/16 p0, 0x3f

    return p0

    :pswitch_1b
    const/16 p0, 0x3e

    return p0

    :pswitch_1e
    const/16 p0, 0x3d

    return p0

    :pswitch_21
    const/16 p0, 0x3c

    return p0

    :pswitch_24
    const/16 p0, 0x3b

    return p0

    :pswitch_27
    const/16 p0, 0x3a

    return p0

    :pswitch_2a
    const/16 p0, 0x39

    return p0

    :pswitch_2d
    const/16 p0, 0x38

    return p0

    :pswitch_30
    const/16 p0, 0x37

    return p0

    :pswitch_33
    const/16 p0, 0x36

    return p0

    :pswitch_36
    const/16 p0, 0x35

    return p0

    :pswitch_39
    const/16 p0, 0x34

    return p0

    :pswitch_3c
    const/16 p0, 0x33

    return p0

    :pswitch_3f
    const/16 p0, 0x32

    return p0

    :pswitch_42
    const/16 p0, 0x31

    return p0

    :pswitch_45
    const/16 p0, 0x30

    return p0

    :pswitch_48
    const/16 p0, 0x2f

    return p0

    :pswitch_4b
    const/16 p0, 0x2e

    return p0

    :pswitch_4e
    const/16 p0, 0x2d

    return p0

    :pswitch_51
    const/16 p0, 0x27

    return p0

    :pswitch_54
    const/16 p0, 0x26

    return p0

    :pswitch_57
    const/16 p0, 0x25

    return p0

    :pswitch_5a
    const/16 p0, 0x24

    return p0

    :pswitch_5d
    const/16 p0, 0x23

    return p0

    :pswitch_60
    const/16 p0, 0x22

    return p0

    :pswitch_63
    const/16 p0, 0x21

    return p0

    :pswitch_66
    const/16 p0, 0x20

    return p0

    :pswitch_69
    const/16 p0, 0x1f

    return p0

    :pswitch_6c
    const/16 p0, 0x1e

    return p0

    :pswitch_6f
    const/16 p0, 0x1d

    return p0

    :pswitch_72
    const/16 p0, 0x1c

    return p0

    :pswitch_75
    const/16 p0, 0x1b

    return p0

    :pswitch_78
    const/16 p0, 0x1a

    return p0

    :pswitch_7b
    const/16 p0, 0x19

    return p0

    :pswitch_7e
    const/16 p0, 0x18

    return p0

    :pswitch_81
    const/16 p0, 0x17

    return p0

    :pswitch_84
    const/16 p0, 0x16

    return p0

    :pswitch_87
    const/16 p0, 0x15

    return p0

    :pswitch_8a
    const/16 p0, 0x14

    return p0

    :pswitch_8d
    const/16 p0, 0x13

    return p0

    :pswitch_90
    const/16 p0, 0x12

    return p0

    :pswitch_93
    const/16 p0, 0x11

    return p0

    :pswitch_96
    const/16 p0, 0x10

    return p0

    :pswitch_99
    const/16 p0, 0xf

    return p0

    :pswitch_9c
    const/16 p0, 0xe

    return p0

    :pswitch_9f
    const/16 p0, 0xd

    return p0

    :pswitch_a2
    const/16 p0, 0xc

    return p0

    :pswitch_a5
    const/16 p0, 0xb

    return p0

    :pswitch_a8
    const/16 p0, 0xa

    return p0

    :pswitch_ab
    const/16 p0, 0x9

    return p0

    :pswitch_ae
    const/16 p0, 0x8

    return p0

    :pswitch_b1
    const/4 p0, 0x7

    return p0

    :pswitch_b3
    const/4 p0, 0x6

    return p0

    :pswitch_b5
    const/4 p0, 0x5

    return p0

    :pswitch_b7
    const/4 p0, 0x4

    return p0

    :pswitch_b9
    const/4 p0, 0x3

    return p0

    :pswitch_bb
    const/4 p0, 0x2

    return p0

    :pswitch_bd
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_bd
        :pswitch_bb
        :pswitch_b9
        :pswitch_b7
        :pswitch_b5
        :pswitch_b3
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
    .end packed-switch

    :pswitch_data_112
    .packed-switch 0x2d
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
    .end packed-switch
.end method

.method protected static halToFrameworkStatusCode(I)I
    .registers 2

    packed-switch p0, :pswitch_data_128

    .line 848
    :pswitch_3
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    const-string v0, "Invalid status code received"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_c
    const/16 p0, 0x71

    return p0

    :pswitch_f
    const/16 p0, 0x70

    return p0

    :pswitch_12
    const/16 p0, 0x6b

    return p0

    :pswitch_15
    const/16 p0, 0x6a

    return p0

    :pswitch_18
    const/16 p0, 0x69

    return p0

    :pswitch_1b
    const/16 p0, 0x68

    return p0

    :pswitch_1e
    const/16 p0, 0x67

    return p0

    :pswitch_21
    const/16 p0, 0x66

    return p0

    :pswitch_24
    const/16 p0, 0x65

    return p0

    :pswitch_27
    const/16 p0, 0x64

    return p0

    :pswitch_2a
    const/16 p0, 0x63

    return p0

    :pswitch_2d
    const/16 p0, 0x62

    return p0

    :pswitch_30
    const/16 p0, 0x61

    return p0

    :pswitch_33
    const/16 p0, 0x60

    return p0

    :pswitch_36
    const/16 p0, 0x5f

    return p0

    :pswitch_39
    const/16 p0, 0x5e

    return p0

    :pswitch_3c
    const/16 p0, 0x5d

    return p0

    :pswitch_3f
    const/16 p0, 0x5c

    return p0

    :pswitch_42
    const/16 p0, 0x59

    return p0

    :pswitch_45
    const/16 p0, 0x58

    return p0

    :pswitch_48
    const/16 p0, 0x57

    return p0

    :pswitch_4b
    const/16 p0, 0x56

    return p0

    :pswitch_4e
    const/16 p0, 0x55

    return p0

    :pswitch_51
    const/16 p0, 0x54

    return p0

    :pswitch_54
    const/16 p0, 0x53

    return p0

    :pswitch_57
    const/16 p0, 0x52

    return p0

    :pswitch_5a
    const/16 p0, 0x51

    return p0

    :pswitch_5d
    const/16 p0, 0x50

    return p0

    :pswitch_60
    const/16 p0, 0x4f

    return p0

    :pswitch_63
    const/16 p0, 0x4e

    return p0

    :pswitch_66
    const/16 p0, 0x4d

    return p0

    :pswitch_69
    const/16 p0, 0x4c

    return p0

    :pswitch_6c
    const/16 p0, 0x4b

    return p0

    :pswitch_6f
    const/16 p0, 0x4a

    return p0

    :pswitch_72
    const/16 p0, 0x49

    return p0

    :pswitch_75
    const/16 p0, 0x48

    return p0

    :pswitch_78
    const/16 p0, 0x44

    return p0

    :pswitch_7b
    const/16 p0, 0x43

    return p0

    :pswitch_7e
    const/16 p0, 0x41

    return p0

    :pswitch_81
    const/16 p0, 0x40

    return p0

    :pswitch_84
    const/16 p0, 0x3f

    return p0

    :pswitch_87
    const/16 p0, 0x3e

    return p0

    :pswitch_8a
    const/16 p0, 0x3d

    return p0

    :pswitch_8d
    const/16 p0, 0x3c

    return p0

    :pswitch_90
    const/16 p0, 0x3b

    return p0

    :pswitch_93
    const/16 p0, 0x3a

    return p0

    :pswitch_96
    const/16 p0, 0x39

    return p0

    :pswitch_99
    const/16 p0, 0x38

    return p0

    :pswitch_9c
    const/16 p0, 0x37

    return p0

    :pswitch_9f
    const/16 p0, 0x36

    return p0

    :pswitch_a2
    const/16 p0, 0x35

    return p0

    :pswitch_a5
    const/16 p0, 0x34

    return p0

    :pswitch_a8
    const/16 p0, 0x33

    return p0

    :pswitch_ab
    const/16 p0, 0x32

    return p0

    :pswitch_ae
    const/16 p0, 0x31

    return p0

    :pswitch_b1
    const/16 p0, 0x30

    return p0

    :pswitch_b4
    const/16 p0, 0x2f

    return p0

    :pswitch_b7
    const/16 p0, 0x2e

    return p0

    :pswitch_ba
    const/16 p0, 0x2d

    return p0

    :pswitch_bd
    const/16 p0, 0x2c

    return p0

    :pswitch_c0
    const/16 p0, 0x2b

    return p0

    :pswitch_c3
    const/16 p0, 0x2a

    return p0

    :pswitch_c6
    const/16 p0, 0x29

    return p0

    :pswitch_c9
    const/16 p0, 0x28

    return p0

    :pswitch_cc
    const/16 p0, 0x27

    return p0

    :pswitch_cf
    const/16 p0, 0x26

    return p0

    :pswitch_d2
    const/16 p0, 0x25

    return p0

    :pswitch_d5
    const/16 p0, 0x23

    return p0

    :pswitch_d8
    const/16 p0, 0x22

    return p0

    :pswitch_db
    const/16 p0, 0x21

    return p0

    :pswitch_de
    const/16 p0, 0x20

    return p0

    :pswitch_e1
    const/16 p0, 0x1f

    return p0

    :pswitch_e4
    const/16 p0, 0x1e

    return p0

    :pswitch_e7
    const/16 p0, 0x1d

    return p0

    :pswitch_ea
    const/16 p0, 0x1c

    return p0

    :pswitch_ed
    const/16 p0, 0x1b

    return p0

    :pswitch_f0
    const/16 p0, 0x19

    return p0

    :pswitch_f3
    const/16 p0, 0x18

    return p0

    :pswitch_f6
    const/16 p0, 0x17

    return p0

    :pswitch_f9
    const/16 p0, 0x16

    return p0

    :pswitch_fc
    const/16 p0, 0x13

    return p0

    :pswitch_ff
    const/16 p0, 0x12

    return p0

    :pswitch_102
    const/16 p0, 0x11

    return p0

    :pswitch_105
    const/16 p0, 0x10

    return p0

    :pswitch_108
    const/16 p0, 0xf

    return p0

    :pswitch_10b
    const/16 p0, 0xe

    return p0

    :pswitch_10e
    const/16 p0, 0xd

    return p0

    :pswitch_111
    const/16 p0, 0xc

    return p0

    :pswitch_114
    const/16 p0, 0xb

    return p0

    :pswitch_117
    const/16 p0, 0xa

    return p0

    :pswitch_11a
    const/4 p0, 0x7

    return p0

    :pswitch_11c
    const/4 p0, 0x6

    return p0

    :pswitch_11e
    const/4 p0, 0x5

    return p0

    :pswitch_120
    const/4 p0, 0x3

    return p0

    :pswitch_122
    const/4 p0, 0x2

    return p0

    :pswitch_124
    const/4 p0, 0x1

    return p0

    :pswitch_126
    const/4 p0, 0x0

    return p0

    :pswitch_data_128
    .packed-switch 0x0
        :pswitch_126
        :pswitch_124
        :pswitch_122
        :pswitch_120
        :pswitch_3
        :pswitch_11e
        :pswitch_11c
        :pswitch_11a
        :pswitch_3
        :pswitch_3
        :pswitch_117
        :pswitch_114
        :pswitch_111
        :pswitch_10e
        :pswitch_10b
        :pswitch_108
        :pswitch_105
        :pswitch_102
        :pswitch_ff
        :pswitch_fc
        :pswitch_3
        :pswitch_3
        :pswitch_f9
        :pswitch_f6
        :pswitch_f3
        :pswitch_f0
        :pswitch_3
        :pswitch_ed
        :pswitch_ea
        :pswitch_e7
        :pswitch_e4
        :pswitch_e1
        :pswitch_de
        :pswitch_db
        :pswitch_d8
        :pswitch_d5
        :pswitch_3
        :pswitch_d2
        :pswitch_cf
        :pswitch_cc
        :pswitch_c9
        :pswitch_c6
        :pswitch_c3
        :pswitch_c0
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_b4
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_3
        :pswitch_7b
        :pswitch_78
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3
        :pswitch_3
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method private handleAssocRejectEvent(Lcom/android/server/wifi/AssocRejectEventInfo;)V
    .registers 9

    .line 317
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 318
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_94

    .line 319
    iget-boolean v1, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->timedOut:Z

    if-nez v1, :cond_94

    .line 320
    iget v1, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    .line 321
    sget-object v2, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "flush PMK cache due to association rejection for config id "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removePmkCacheEntry(I)V

    .line 325
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    .line 326
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v0

    if-eqz v0, :cond_94

    .line 328
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v2

    const/16 v3, 0xf

    const/4 v4, 0x1

    if-ne v2, v4, :cond_4e

    if-ne v1, v3, :cond_4e

    .line 330
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v1, "WEP incorrect password"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    goto :goto_69

    .line 332
    :cond_4e
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_94

    if-eq v1, v3, :cond_62

    if-ne v1, v4, :cond_5a

    goto :goto_62

    .line 351
    :cond_5a
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v1, "SAE association rejection"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    goto :goto_94

    .line 348
    :cond_62
    :goto_62
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v1, "SAE incorrect password"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 360
    :goto_69
    :try_start_69
    iget-object v0, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0
    :try_end_6f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_69 .. :try_end_6f} :catch_71

    :goto_6f
    move-object v6, v0

    goto :goto_89

    .line 362
    :catch_71
    sget-object v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid bssid obtained from supplicant "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    sget-object v0, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    goto :goto_6f

    .line 365
    :goto_89
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    const/4 v4, -0x1

    iget-object v5, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    .line 369
    :cond_94
    :goto_94
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastAssociationRejectionEvent(Ljava/lang/String;Lcom/android/server/wifi/AssocRejectEventInfo;)V

    const/4 p1, 0x2

    .line 370
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    return-void
.end method

.method private parseAnqpElement(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
    .registers 6

    .line 121
    const-string v0, "Failed parsing ANQP element payload: "

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 123
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/Constants;->getANQPElementID(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 125
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 124
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser;->parseElement(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p1

    goto :goto_28

    :catchall_18
    move-exception p1

    goto :goto_3e

    :catch_1a
    move-exception p2

    goto :goto_2a

    .line 127
    :cond_1c
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 126
    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser;->parseHS20Element(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p1
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_28} :catch_1a
    .catch Ljava/nio/BufferUnderflowException; {:try_start_5 .. :try_end_28} :catch_1a
    .catchall {:try_start_5 .. :try_end_28} :catchall_18

    :goto_28
    :try_start_28
    monitor-exit p0

    return-object p1

    .line 129
    :goto_2a
    sget-object v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 130
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 132
    :goto_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_28 .. :try_end_3f} :catchall_18

    throw p1
.end method

.method protected static supplicantHidlStateToFrameworkState(I)Landroid/net/wifi/SupplicantState;
    .registers 2

    packed-switch p0, :pswitch_data_28

    .line 107
    const-string v0, "Invalid state: "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 105
    :pswitch_a
    sget-object p0, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 103
    :pswitch_d
    sget-object p0, Landroid/net/wifi/SupplicantState;->GROUP_HANDSHAKE:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 101
    :pswitch_10
    sget-object p0, Landroid/net/wifi/SupplicantState;->FOUR_WAY_HANDSHAKE:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 99
    :pswitch_13
    sget-object p0, Landroid/net/wifi/SupplicantState;->ASSOCIATED:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 97
    :pswitch_16
    sget-object p0, Landroid/net/wifi/SupplicantState;->ASSOCIATING:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 95
    :pswitch_19
    sget-object p0, Landroid/net/wifi/SupplicantState;->AUTHENTICATING:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 93
    :pswitch_1c
    sget-object p0, Landroid/net/wifi/SupplicantState;->SCANNING:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 91
    :pswitch_1f
    sget-object p0, Landroid/net/wifi/SupplicantState;->INACTIVE:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 89
    :pswitch_22
    sget-object p0, Landroid/net/wifi/SupplicantState;->INTERFACE_DISABLED:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 87
    :pswitch_25
    sget-object p0, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    return-object p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method


# virtual methods
.method public onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
    .registers 7

    .line 236
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 237
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onAnqpQueryDone"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 238
    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AnqpData;)V

    .line 239
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AnqpData;)V
    .registers 8

    .line 214
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 215
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;->venueName:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 216
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPRoamingConsortium:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;->roamingConsortium:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 217
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPIPAddrAvailability:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;->ipAddrTypeAvailability:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 219
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPNAIRealm:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;->naiRealm:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 220
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQP3GPPNetwork:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;->anqp3gppCellularNetwork:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 221
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPDomName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p2, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;->domainName:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    if-eqz p4, :cond_38

    .line 223
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueUrl:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p4, p4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AnqpData;->venueUrl:Ljava/util/ArrayList;

    invoke-direct {p0, v0, p2, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 225
    :cond_38
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSFriendlyName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p4, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;->operatorFriendlyName:Ljava/util/ArrayList;

    invoke-direct {p0, v0, p2, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 226
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSWANMetrics:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p4, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;->wanMetrics:Ljava/util/ArrayList;

    invoke-direct {p0, v0, p2, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 227
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSConnCapability:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p4, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;->connectionCapability:Ljava/util/ArrayList;

    invoke-direct {p0, v0, p2, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 228
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSOSUProviders:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;->osuProvidersList:Ljava/util/ArrayList;

    invoke-direct {p0, v0, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/util/ArrayList;)V

    .line 229
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    new-instance p3, Lcom/android/server/wifi/hotspot2/AnqpEvent;

    .line 230
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {p3, v1, v2, v0}, Lcom/android/server/wifi/hotspot2/AnqpEvent;-><init>(JLjava/util/Map;)V

    .line 229
    invoke-virtual {p2, p0, p3}, Lcom/android/server/wifi/WifiMonitor;->broadcastAnqpDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/AnqpEvent;)V

    return-void
.end method

.method public onAssociationRejected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;)V
    .registers 5

    .line 375
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->statusCode:I

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->halToFrameworkStatusCode(I)I

    move-result v0

    iput v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->statusCode:I

    .line 376
    iget-byte v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->mboAssocDisallowedReason:B

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->halToFrameworkMboAssocDisallowedReasonCode(B)B

    move-result v0

    iput-byte v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->mboAssocDisallowedReason:B

    .line 378
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->ssid:Ljava/util/ArrayList;

    .line 380
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v1

    invoke-static {v1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 379
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    .line 381
    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v0

    .line 378
    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;->ssid:Ljava/util/ArrayList;

    .line 382
    new-instance v0, Lcom/android/server/wifi/AssocRejectEventInfo;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/AssocRejectEventInfo;-><init>(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;)V

    .line 383
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->handleAssocRejectEvent(Lcom/android/server/wifi/AssocRejectEventInfo;)V

    return-void
.end method

.method public onAssociationRejected([BIZ)V
    .registers 7

    .line 388
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 389
    :try_start_3
    new-instance v1, Lcom/android/server/wifi/AssocRejectEventInfo;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 391
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    .line 392
    invoke-static {p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->halToFrameworkStatusCode(I)I

    move-result p2

    invoke-direct {v1, v2, p1, p2, p3}, Lcom/android/server/wifi/AssocRejectEventInfo;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 393
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->handleAssocRejectEvent(Lcom/android/server/wifi/AssocRejectEventInfo;)V

    .line 394
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method

.method public onAuthenticationTimeout([B)V
    .registers 11

    .line 399
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 400
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onAuthenticationTimeout"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 401
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 402
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 404
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-nez v2, :cond_24

    .line 405
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForWapiPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_4a

    goto :goto_24

    :catchall_21
    move-exception v0

    move-object p0, v0

    goto :goto_5b

    .line 406
    :cond_24
    :goto_24
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v0

    if-nez v0, :cond_4a

    iget v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    const/4 v2, 0x7

    if-ne v0, v2, :cond_4a

    .line 412
    sget-object v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    const-string v2, "EAPOL H/S failed in first connect attempt. Possibly a wrong password"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 415
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v8

    const/4 v5, 0x2

    const/4 v6, -0x1

    .line 413
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    goto :goto_59

    .line 417
    :cond_4a
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 419
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v7

    const/4 v4, 0x1

    const/4 v5, -0x1

    .line 417
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    .line 421
    :goto_59
    monitor-exit v1

    return-void

    :goto_5b
    monitor-exit v1
    :try_end_5c
    .catchall {:try_start_3 .. :try_end_5c} :catchall_21

    throw p0
.end method

.method public onBssidChanged(B[B)V
    .registers 6

    .line 426
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 427
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onBssidChanged"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    if-nez p1, :cond_1a

    .line 429
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 430
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    .line 429
    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/WifiMonitor;->broadcastTargetBssidEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :catchall_18
    move-exception p0

    goto :goto_2a

    :cond_1a
    const/4 v1, 0x1

    if-ne p1, v1, :cond_28

    .line 432
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 433
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    .line 432
    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/WifiMonitor;->broadcastAssociatedBssidEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    :cond_28
    :goto_28
    monitor-exit v0

    return-void

    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_18

    throw p0
.end method

.method public onDisconnected([BZI)V
    .registers 17

    move/from16 v0, p3

    .line 279
    const-string v1, "Flushing PMK cache for config id: "

    const-string v3, "onDisconnected state="

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 280
    :try_start_9
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v5, "onDisconnected"

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 281
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isVerboseLoggingEnabled()Z

    move-result v4

    if-eqz v4, :cond_40

    .line 282
    sget-object v4, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " locallyGenerated="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " reasonCode="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_40

    :catchall_3c
    move-exception v0

    move-object p0, v0

    goto/16 :goto_b5

    .line 286
    :cond_40
    :goto_40
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->halToFrameworkReasonCode(I)I

    move-result v3

    .line 287
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 288
    invoke-virtual {v0, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_a5

    const/4 v4, 0x2

    if-ne v3, v4, :cond_70

    .line 291
    sget-object v4, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " because previous authentication is not valid."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget v4, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removePmkCacheEntry(I)V

    .line 296
    :cond_70
    iget v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    const/4 v4, 0x7

    if-ne v1, v4, :cond_8b

    .line 297
    invoke-static {v0, p2, v3}, Lcom/android/server/wifi/util/NativeUtil;->isEapol4WayHandshakeFailureDueToWrongPassword(Landroid/net/wifi/WifiConfiguration;ZI)Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 299
    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v11, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 301
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v12

    const/4 v9, 0x2

    const/4 v10, -0x1

    .line 299
    invoke-virtual/range {v7 .. v12}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    goto :goto_a5

    .line 302
    :cond_8b
    iget v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    const/4 v4, 0x6

    if-ne v1, v4, :cond_a5

    .line 303
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForEnterpriseNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_a5

    .line 304
    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v11, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 306
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v12

    const/4 v9, 0x3

    const/4 v10, -0x1

    .line 304
    invoke-virtual/range {v7 .. v12}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    .line 309
    :cond_a5
    :goto_a5
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 311
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    move v2, p2

    .line 309
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkDisconnectionEvent(Ljava/lang/String;ZILjava/lang/String;Ljava/lang/String;)V

    .line 312
    monitor-exit v6

    return-void

    :goto_b5
    monitor-exit v6
    :try_end_b6
    .catchall {:try_start_9 .. :try_end_b6} :catchall_3c

    throw p0
.end method

.method public onEapFailure()V
    .registers 2

    const/4 v0, -0x1

    .line 451
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onEapFailure(I)V

    return-void
.end method

.method public onEapFailure(I)V
    .registers 11

    .line 439
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 440
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onEapFailure"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 441
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    sget-object v8, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    const/4 v5, 0x3

    move v6, p1

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    const/4 p1, 0x2

    .line 444
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    .line 445
    monitor-exit v1

    return-void

    :catchall_1c
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1c

    throw p0
.end method

.method public onExtRadioWorkStart(I)V
    .registers 3

    .line 485
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 486
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v0, "onExtRadioWorkStart"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 487
    monitor-exit p1

    return-void

    :catchall_c
    move-exception p0

    monitor-exit p1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public onExtRadioWorkTimeout(I)V
    .registers 3

    .line 492
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 493
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v0, "onExtRadioWorkTimeout"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 494
    monitor-exit p1

    return-void

    :catchall_c
    move-exception p0

    monitor-exit p1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public onHs20DeauthImminentNotice([BIILjava/lang/String;)V
    .registers 9

    .line 268
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 269
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onHs20DeauthImminentNotice"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 270
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 272
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const/4 p1, 0x1

    if-ne p2, p1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    invoke-static {v2, v3, p4, p1, p3}, Lcom/android/server/wifi/hotspot2/WnmData;->createDeauthImminentEvent(JLjava/lang/String;ZI)Lcom/android/server/wifi/hotspot2/WnmData;

    move-result-object p1

    .line 270
    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastWnmEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/WnmData;)V

    .line 274
    monitor-exit v0

    return-void

    :catchall_24
    move-exception p0

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_24

    throw p0
.end method

.method public onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V
    .registers 12

    .line 245
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 246
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onHs20IconQueryDone"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    new-instance v2, Lcom/android/server/wifi/hotspot2/IconEvent;

    .line 249
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 250
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v7

    move-object v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/hotspot2/IconEvent;-><init>(JLjava/lang/String;I[B)V

    .line 247
    invoke-virtual {v0, p0, v2}, Lcom/android/server/wifi/WifiMonitor;->broadcastIconDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/IconEvent;)V

    .line 251
    monitor-exit v1

    return-void

    :catchall_29
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_29

    throw p0
.end method

.method public onHs20SubscriptionRemediation([BBLjava/lang/String;)V
    .registers 8

    .line 256
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 257
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onHs20SubscriptionRemediation"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 258
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 260
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3, p3, p2}, Lcom/android/server/wifi/hotspot2/WnmData;->createRemediationEvent(JLjava/lang/String;I)Lcom/android/server/wifi/hotspot2/WnmData;

    move-result-object p1

    .line 258
    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastWnmEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/WnmData;)V

    .line 262
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method public onNetworkAdded(I)V
    .registers 5

    .line 156
    const-string v0, "onNetworkAdded id="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 157
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 158
    monitor-exit v1

    return-void

    :catchall_18
    move-exception p0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method public onNetworkRemoved(I)V
    .registers 6

    .line 163
    const-string v0, "onNetworkRemoved id="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 164
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    const/4 p1, 0x2

    .line 166
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    .line 167
    monitor-exit v1

    return-void

    :catchall_1b
    move-exception p0

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    .line 207
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onStateChanged(I[BILjava/util/ArrayList;Z)V

    return-void
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;Z)V
    .registers 16

    .line 175
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 176
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onStateChanged"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 178
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->supplicantHidlStateToFrameworkState(I)Landroid/net/wifi/SupplicantState;

    move-result-object v9

    .line 179
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 180
    invoke-static {p4}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p4

    invoke-static {p4}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object p4

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    .line 179
    invoke-virtual {v0, p4, v2}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v6

    .line 181
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v7

    if-eqz p1, :cond_2a

    .line 185
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStateBeforeDisconnect:I

    goto :goto_2a

    :catchall_27
    move-exception v0

    move-object p0, v0

    goto :goto_69

    :cond_2a
    :goto_2a
    const/4 p2, 0x4

    const/16 p4, 0x9

    if-eq p1, p2, :cond_37

    const/4 p2, 0x5

    if-eq p1, p2, :cond_37

    const/4 p2, 0x6

    if-eq p1, p2, :cond_37

    if-ne p1, p4, :cond_45

    .line 190
    :cond_37
    invoke-virtual {v6}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 191
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, p3, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->updateOnLinkedNetworkRoaming(Ljava/lang/String;IZ)Z

    :cond_45
    if-ne p1, p4, :cond_59

    .line 195
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    .line 196
    invoke-virtual {p1, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v5

    move-object v8, v7

    move-object v7, v6

    move v6, p5

    .line 195
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkConnectionEvent(Ljava/lang/String;IZLandroid/net/wifi/WifiSsid;Ljava/lang/String;)V

    move-object v6, v7

    move-object v7, v8

    .line 199
    :cond_59
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    .line 200
    invoke-virtual {p0, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v5

    const/4 v8, 0x0

    .line 199
    invoke-virtual/range {v3 .. v9}, Lcom/android/server/wifi/WifiMonitor;->broadcastSupplicantStateChangeEvent(Ljava/lang/String;ILandroid/net/wifi/WifiSsid;Ljava/lang/String;ILandroid/net/wifi/SupplicantState;)V

    .line 202
    monitor-exit v1

    return-void

    :goto_69
    monitor-exit v1
    :try_end_6a
    .catchall {:try_start_3 .. :try_end_6a} :catchall_27

    throw p0
.end method

.method public onWpsEventFail([BSS)V
    .registers 6

    .line 464
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 465
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v1, "onWpsEventFail"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    const/16 v0, 0x10

    if-ne p2, v0, :cond_1a

    if-nez p3, :cond_1a

    .line 468
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsTimeoutEvent(Ljava/lang/String;)V

    goto :goto_21

    :catchall_18
    move-exception p0

    goto :goto_23

    .line 470
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p2, p3}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsFailEvent(Ljava/lang/String;II)V

    .line 472
    :goto_21
    monitor-exit p1

    return-void

    :goto_23
    monitor-exit p1
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_18

    throw p0
.end method

.method public onWpsEventPbcOverlap()V
    .registers 4

    .line 477
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 478
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onWpsEventPbcOverlap"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 479
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsOverlapEvent(Ljava/lang/String;)V

    .line 480
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public onWpsEventSuccess()V
    .registers 3

    .line 456
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v1, "onWpsEventSuccess"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 457
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 458
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsSuccessEvent(Ljava/lang/String;)V

    .line 459
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_13

    throw p0
.end method
