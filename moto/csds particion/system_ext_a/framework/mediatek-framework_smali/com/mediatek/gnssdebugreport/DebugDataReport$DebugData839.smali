.class public Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;
.super Ljava/lang/Object;
.source "DebugDataReport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/gnssdebugreport/DebugDataReport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DebugData839"
.end annotation


# static fields
.field public static blacklist KEY_BLANKING:Ljava/lang/String;

.field public static blacklist KEY_CB:Ljava/lang/String;

.field public static blacklist KEY_CLK_TEMP:Ljava/lang/String;

.field public static blacklist KEY_CLK_TEMP_RATE:Ljava/lang/String;

.field public static blacklist KEY_COMP_CB:Ljava/lang/String;

.field public static blacklist KEY_COMP_CD_RATE:Ljava/lang/String;

.field public static blacklist KEY_DIGITAL_I:Ljava/lang/String;

.field public static blacklist KEY_DIGITAL_Q:Ljava/lang/String;

.field public static blacklist KEY_EPO_AGE:Ljava/lang/String;

.field public static blacklist KEY_FG_EVEN_CAL_TSX_FILE:Ljava/lang/String;

.field public static blacklist KEY_FG_EVEN_SAVE_TSX_TABLE:Ljava/lang/String;

.field public static blacklist KEY_GNSS_ABN:Ljava/lang/String;

.field public static blacklist KEY_GNSS_OPER_MODE:Ljava/lang/String;

.field public static blacklist KEY_HAVE_EPO:Ljava/lang/String;

.field public static blacklist KEY_INIT_GPS_SEC:Ljava/lang/String;

.field public static blacklist KEY_INIT_L1H_HGT:Ljava/lang/String;

.field public static blacklist KEY_INIT_L1H_LAT:Ljava/lang/String;

.field public static blacklist KEY_INIT_L1H_LNG:Ljava/lang/String;

.field public static blacklist KEY_INIT_PACC:Ljava/lang/String;

.field public static blacklist KEY_INIT_SRC:Ljava/lang/String;

.field public static blacklist KEY_INIT_TIME_SRC:Ljava/lang/String;

.field public static blacklist KEY_L1_AIC:Ljava/lang/String;

.field public static blacklist KEY_L1_DUTY_CYCLE:Ljava/lang/String;

.field public static blacklist KEY_L1_EPH_NUM:Ljava/lang/String;

.field public static blacklist KEY_L1_SV_NUM:Ljava/lang/String;

.field public static blacklist KEY_L1_TOP4_CNR:Ljava/lang/String;

.field public static blacklist KEY_L1_USED_NUM:Ljava/lang/String;

.field public static blacklist KEY_L5_AIC:Ljava/lang/String;

.field public static blacklist KEY_L5_EPH_NUM:Ljava/lang/String;

.field public static blacklist KEY_L5_SV_NUM:Ljava/lang/String;

.field public static blacklist KEY_L5_TOP4_CNR:Ljava/lang/String;

.field public static blacklist KEY_L5_USED_NUM:Ljava/lang/String;

.field public static blacklist KEY_LS_VALID:Ljava/lang/String;

.field public static blacklist KEY_MPE_VALID:Ljava/lang/String;

.field public static blacklist KEY_NAVIC_SV_NUM:Ljava/lang/String;

.field public static blacklist KEY_NOISE_FLOOR:Ljava/lang/String;

.field public static blacklist KEY_NO_FIX_TIME:Ljava/lang/String;

.field public static blacklist KEY_PGA:Ljava/lang/String;

.field public static blacklist KEY_RF_GAIN:Ljava/lang/String;

.field public static blacklist KEY_SAT:Ljava/lang/String;

.field public static blacklist KEY_SENSOR_HACC:Ljava/lang/String;

.field public static blacklist KEY_SV_NUM:Ljava/lang/String;

.field public static blacklist KEY_TOP4_CNR:Ljava/lang/String;

.field public static blacklist KEY_TT4_SV:Ljava/lang/String;

.field public static blacklist KEY_TTFF:Ljava/lang/String;

.field public static blacklist KEY_XTAL_JUMP_DETEC:Ljava/lang/String;


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/gnssdebugreport/DebugDataReport;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 8
    const-string v0, "cb"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_CB:Ljava/lang/String;

    .line 9
    const-string v0, "compCb"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_COMP_CB:Ljava/lang/String;

    .line 10
    const-string v0, "clkTemp"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_CLK_TEMP:Ljava/lang/String;

    .line 11
    const-string v0, "saturation"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_SAT:Ljava/lang/String;

    .line 12
    const-string v0, "pga"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_PGA:Ljava/lang/String;

    .line 13
    const-string v0, "ttff"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_TTFF:Ljava/lang/String;

    .line 14
    const-string v0, "svnum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_SV_NUM:Ljava/lang/String;

    .line 15
    const-string v0, "tt4Sv"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_TT4_SV:Ljava/lang/String;

    .line 16
    const-string v0, "top4Cnr"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_TOP4_CNR:Ljava/lang/String;

    .line 17
    const-string v0, "initLlhLng"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_INIT_L1H_LNG:Ljava/lang/String;

    .line 18
    const-string v0, "initLlhLat"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_INIT_L1H_LAT:Ljava/lang/String;

    .line 19
    const-string v0, "initLlhHgt"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_INIT_L1H_HGT:Ljava/lang/String;

    .line 20
    const-string v0, "initSrc"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_INIT_SRC:Ljava/lang/String;

    .line 21
    const-string v0, "initPacc"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_INIT_PACC:Ljava/lang/String;

    .line 22
    const-string v0, "haveEpo"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_HAVE_EPO:Ljava/lang/String;

    .line 23
    const-string v0, "epoAge"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_EPO_AGE:Ljava/lang/String;

    .line 24
    const-string v0, "sensorHacc"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_SENSOR_HACC:Ljava/lang/String;

    .line 25
    const-string v0, "mpeValid"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_MPE_VALID:Ljava/lang/String;

    .line 26
    const-string v0, "lsvalid"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_LS_VALID:Ljava/lang/String;

    .line 27
    const-string v0, "noiseFloor"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_NOISE_FLOOR:Ljava/lang/String;

    .line 28
    const-string v0, "initTimeSrc"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_INIT_TIME_SRC:Ljava/lang/String;

    .line 29
    const-string v0, "initGpsSec"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_INIT_GPS_SEC:Ljava/lang/String;

    .line 30
    const-string v0, "clkTempRate"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_CLK_TEMP_RATE:Ljava/lang/String;

    .line 31
    const-string v0, "compCdRate"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_COMP_CD_RATE:Ljava/lang/String;

    .line 32
    const-string v0, "xtalJumpDetec"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_XTAL_JUMP_DETEC:Ljava/lang/String;

    .line 33
    const-string v0, "digitalI"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_DIGITAL_I:Ljava/lang/String;

    .line 34
    const-string v0, "digitalQ"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_DIGITAL_Q:Ljava/lang/String;

    .line 35
    const-string v0, "blanking"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_BLANKING:Ljava/lang/String;

    .line 36
    const-string v0, "l1DutyCycle"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L1_DUTY_CYCLE:Ljava/lang/String;

    .line 37
    const-string v0, "l1SvNum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L1_SV_NUM:Ljava/lang/String;

    .line 38
    const-string v0, "l5SvNum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L5_SV_NUM:Ljava/lang/String;

    .line 39
    const-string v0, "l1Top4Cnr"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L1_TOP4_CNR:Ljava/lang/String;

    .line 40
    const-string v0, "l5Top4Cnr"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L5_TOP4_CNR:Ljava/lang/String;

    .line 41
    const-string v0, "navicSvNum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_NAVIC_SV_NUM:Ljava/lang/String;

    .line 42
    const-string v0, "l1UsedNum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L1_USED_NUM:Ljava/lang/String;

    .line 43
    const-string v0, "l5UsedNum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L5_USED_NUM:Ljava/lang/String;

    .line 44
    const-string v0, "l1EphNum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L1_EPH_NUM:Ljava/lang/String;

    .line 45
    const-string v0, "l5EphNum"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L5_EPH_NUM:Ljava/lang/String;

    .line 46
    const-string v0, "noFixTime"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_NO_FIX_TIME:Ljava/lang/String;

    .line 47
    const-string v0, "fgEvenSaveTsxTable"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_FG_EVEN_SAVE_TSX_TABLE:Ljava/lang/String;

    .line 48
    const-string v0, "fgEvenCalTsxFile"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_FG_EVEN_CAL_TSX_FILE:Ljava/lang/String;

    .line 49
    const-string v0, "gnssOperMode"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_GNSS_OPER_MODE:Ljava/lang/String;

    .line 50
    const-string v0, "l1Aic"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L1_AIC:Ljava/lang/String;

    .line 51
    const-string v0, "l5Aic"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_L5_AIC:Ljava/lang/String;

    .line 52
    const-string v0, "rfGain"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_RF_GAIN:Ljava/lang/String;

    .line 53
    const-string v0, "gnssAbn"

    sput-object v0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->KEY_GNSS_ABN:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/gnssdebugreport/DebugDataReport;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/gnssdebugreport/DebugDataReport;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 7
    iput-object p1, p0, Lcom/mediatek/gnssdebugreport/DebugDataReport$DebugData839;->this$0:Lcom/mediatek/gnssdebugreport/DebugDataReport;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
