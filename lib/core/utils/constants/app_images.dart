/// App image paths and constants
class AppImages {
  AppImages._();

  // ─── Cloudinary URL helpers ───────────────────────────────────────────
  // Base transform: auto-format (WebP/AVIF) + auto-quality for best speed & quality
  static const String _base =
      'https://res.cloudinary.com/dkuyfevtc/image/upload';

  /// Apply Cloudinary transformations to a raw URL.
  /// [width] – resize width (Cloudinary keeps aspect ratio).
  /// If [width] is null, only format+quality optimization is applied.
  static String _url(String path, {int? width}) {
    final transforms = width != null
        ? 'f_auto,q_auto,w_$width'
        : 'f_auto,q_auto';
    return '$_base/$transforms/$path';
  }
  // ─── Background images ────────────────────────────────────────────────
  // Hero bg is displayed full-width, so use 1200px
  static final String heroBg = _url('v1770737248/bg_rlfhes.png', width: 1200);

  // ─── Profile ──────────────────────────────────────────────────────────
  // Profile card is max ~500px wide
  static final String profile = _url(
    'v1797190085/Profile_l2lqzf.png',
    width: 500,
  );

  // ─── Project screenshot helpers ───────────────────────────────────────
  // Phone mockup screenshots are ~220px wide → serve at 440px (2x retina)
  static const int _screenshotWidth = 440;

  static final List<String> crustPizzaImages = [
    _url('v1797169267/crustpizza_xhbtwy.jpg', width:1200),
    _url('v1796968651/crustpizza1_dwa4mu.png', width: _screenshotWidth),
    _url('v1796968662/crustpizza2_lppivb.png', width: _screenshotWidth),
    _url('v1796968673/crustpizza3_wzij97.png', width: _screenshotWidth),
    _url('v1796968681/crustpizza4_rry50m.png', width: _screenshotWidth),
    _url('v1796968684/crustpizza5_tpuqno.png', width: _screenshotWidth),
    _url('v1796968687/crustpizza6_etxkqa.png', width: _screenshotWidth),
    _url('v1796968693/crustpizza7_xdehql.png', width: _screenshotWidth),
    _url('v1796968698/crustpizza8_fg4x19.png', width: _screenshotWidth),
    _url('v1796968702/crustpizza9_dqwsqr.png', width: _screenshotWidth),
    _url('v1796968705/crustpizza10_sezxm8.png', width: _screenshotWidth),
  ];

  static final List<String> macrofitImages = [
    _url('v1797169640/macrofit_pfmpy7.jpg', width: 1200),
    _url('v1796970779/macrofit1_m1gy8f.png', width: _screenshotWidth),
    _url('v1796970783/macrofit2_gtpo9u.png', width: _screenshotWidth),
    _url('v1796970787/macrofit3_tpvvo1.png', width: _screenshotWidth),
    _url('v1796970790/macrofit4_nzlrj2.png', width: _screenshotWidth),
    _url('v1796970794/macrofit5_mrihgu.png', width: _screenshotWidth),
  ];
  static final List<String> goGetImages = [
    _url('v1797183803/goget_aaipyi.jpg', width: 1200),
    _url('v1796971224/goget1_ag0zj7.png', width: _screenshotWidth),
    _url('v1796971232/goget2_jmxm1i.png', width: _screenshotWidth),
    _url('v1796971229/goget3_c2vvgu.png', width: _screenshotWidth),
    _url('v1796971239/goget4_sbwrdj.png', width: _screenshotWidth),
    _url('v1796971243/goget5_bxyyhq.png', width: _screenshotWidth),
    _url('v1796971246/goget6_e3wcid.png', width: _screenshotWidth),
    _url('v1796971249/goget7_c0dy2l.png', width: _screenshotWidth),
    _url('v1796971252/goget8_ji8cd4.png', width: _screenshotWidth),
  ];
  static final List<String> xSimImages = [
    _url('v1797170169/xsim_xufxhm.jpg', width: 1200),
    _url('v1797170668/xsim1_xdumzq.jpg', width: _screenshotWidth),
    _url('v1797170671/xsim2_ifgb2d.jpg', width: _screenshotWidth),
    _url('v1797170674/xsim3_cumlec.jpg', width: _screenshotWidth),
    _url('v1797170681/xsim4_e7ajxm.jpg', width: _screenshotWidth),
    _url('v1797170678/xsim5_gqmeyt.jpg', width: _screenshotWidth),
    _url('v1797170684/xsim6_oes1ci.jpg', width: _screenshotWidth),
  ];

  // brain gurd project images
  static final List<String> brainGurdImages = [
    _url('v1797184477/Gemini_Generated_Image_c4a4mcc4a4mcc4a4_cqjfyt.jpg', width: 1200),
    _url('v1770740106/braingurd1_jovn4z.png', width: _screenshotWidth),
    _url('v1770740109/braingurd2_xgogr8.png', width: _screenshotWidth),
    _url('v1770740104/braingurd3_copg6v.png', width: _screenshotWidth),
  ];

  // Deep Quran project images
  static final List<String> deepQuranImages = [
     _url('v1797169476/deep_quran_i44sns.jpg', width: 1200),
    _url('v1797169485/deep_quran1_dvcydn.jpg', width: _screenshotWidth),
    _url('v1797169489/deep_quran2_rwkwb4.jpg', width: _screenshotWidth),
    _url('v1797169494/deep_quran3_el8q7k.jpg', width: _screenshotWidth),
    _url('v1797169500/deep_quran4_poz6mg.jpg', width: _screenshotWidth),
    _url('v1797169504/deep_quran5_a3gvii.jpg', width: _screenshotWidth),
    _url('v1797169508/deep_quran6_vx01vd.jpg', width: _screenshotWidth),
    _url('v1797169515/deep_quran7_ozakjd.jpg', width: _screenshotWidth),
  ];

  // giomax project images
  static final List<String> medConnectImages = [
    _url('v1797183550/giomax_q7hgj8.jpg', width: 1200),
    _url('v1770740786/giomax1_leqp7p.png', width: _screenshotWidth),
    _url('v1770740789/giomax2_et8fzg.png', width: _screenshotWidth),
    _url('v1770740790/giomax3_wbqswr.png', width: _screenshotWidth),
    _url('v1770740791/giomax4_evte6k.png', width: _screenshotWidth),
    _url('v1770740791/giomax5_joe1jv.png', width: _screenshotWidth),
    _url('v1770740793/giomax6_rnedzq.png', width: _screenshotWidth),
    _url('v1770740794/giomax7_wgew9f.png', width: _screenshotWidth),
    _url('v1770740795/giomax8_ghvqlx.png', width: _screenshotWidth),
    _url('v1770740796/giomax9_jyqegh.png', width: _screenshotWidth),
    _url('v1770740786/giomax10_lhpjfo.jpg', width: _screenshotWidth),
    _url('v1770740787/giomax11_ed0am7.jpg', width: _screenshotWidth),
  ];

  // Medix project images
  static final List<String> medixImages = [
    _url('v1797184437/medix_wck1xw.jpg', width: 1200),
    _url('v1770740643/medix_squ5mc.png', width: _screenshotWidth),
    _url('v1770740643/medix1_c4gb4s.png', width: _screenshotWidth),
    _url('v1770740644/medix2_fz8klm.png', width: _screenshotWidth),
    _url('v1770740644/medix3_obhyuz.png', width: _screenshotWidth),
    _url('v1770740644/medix4_dxd7ei.png', width: _screenshotWidth),
    _url('v1770740646/medix5_olavds.png', width: _screenshotWidth),
  ];

  // reparo project images
  static final List<String> reparoImages = [
    _url('v1797183921/reparo0_yvpeok.jpg', width: 1200),
    _url('v1770740689/reparo_zhnx7h.jpg', width: _screenshotWidth),
    _url('v1770740690/reparo1_e2pnl6.png', width: _screenshotWidth),
    _url('v1770740691/reparo2_qmvp3x.png', width: _screenshotWidth),
    _url('v1770740691/reparo3_novtpr.png', width: _screenshotWidth),
    _url('v1770740692/reparo4_dtnrw6.png', width: _screenshotWidth),
    _url('v1770740693/reparo5_jj7v3w.jpg', width: _screenshotWidth),
    _url('v1770740694/reparo6_mlhg4c.png', width: _screenshotWidth),
    _url('v1770740695/reparo7_xbjply.png', width: _screenshotWidth),
    _url('v1770740695/reparo8_ter4nj.png', width: _screenshotWidth),
    _url('v1770740696/reparo9_szyo4u.png', width: _screenshotWidth),
  ];

  // TradeBridge project images
  static final List<String> tradeBridgeImages = [
    _url('v1797184265/trade_bridge_emj4zt.jpg', width: 1200),
    _url('v1770740737/hamdan1_iaendk.png', width: _screenshotWidth),
    _url('v1770740738/hamdan2_ljyy0o.png', width: _screenshotWidth),
    _url('v1770740739/hamdan3_llxtql.png', width: _screenshotWidth),
    _url('v1770740740/hamdan4_g23epr.png', width: _screenshotWidth),
    _url('v1770740741/hamdan5_t4f5ck.png', width: _screenshotWidth),
    _url('v1770740742/hamdan6_smsyvx.png', width: _screenshotWidth),
    _url('v1770740743/hamdan7_fimsw4.png', width: _screenshotWidth),
    _url('v1770740744/hamdan8_s53dvg.png', width: _screenshotWidth),
  ];
}
