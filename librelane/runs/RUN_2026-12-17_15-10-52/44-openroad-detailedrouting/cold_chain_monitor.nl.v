module cold_chain_monitor (alarm_hi,
    alarm_lo,
    clk,
    rst_n,
    rx,
    scl_oe,
    sda_i,
    sda_oe,
    tx);
 output alarm_hi;
 output alarm_lo;
 input clk;
 input rst_n;
 input rx;
 output scl_oe;
 input sda_i;
 output sda_oe;
 output tx;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0288_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0561_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0577_;
 wire _0578_;
 wire _0579_;
 wire _0580_;
 wire _0581_;
 wire _0582_;
 wire _0583_;
 wire _0584_;
 wire _0585_;
 wire _0586_;
 wire _0587_;
 wire _0588_;
 wire _0589_;
 wire _0590_;
 wire _0591_;
 wire _0592_;
 wire _0593_;
 wire _0594_;
 wire _0595_;
 wire _0596_;
 wire _0597_;
 wire _0598_;
 wire _0599_;
 wire _0600_;
 wire _0601_;
 wire _0602_;
 wire _0603_;
 wire _0604_;
 wire _0605_;
 wire _0606_;
 wire _0607_;
 wire _0608_;
 wire _0609_;
 wire _0610_;
 wire _0611_;
 wire _0612_;
 wire _0613_;
 wire _0614_;
 wire _0615_;
 wire _0616_;
 wire _0617_;
 wire _0618_;
 wire _0619_;
 wire _0620_;
 wire _0621_;
 wire _0622_;
 wire _0623_;
 wire _0624_;
 wire _0625_;
 wire _0626_;
 wire _0627_;
 wire _0628_;
 wire _0629_;
 wire _0630_;
 wire _0631_;
 wire _0632_;
 wire _0633_;
 wire _0634_;
 wire _0635_;
 wire _0636_;
 wire _0637_;
 wire _0638_;
 wire _0639_;
 wire _0640_;
 wire _0641_;
 wire _0642_;
 wire _0643_;
 wire _0644_;
 wire _0645_;
 wire _0646_;
 wire _0647_;
 wire _0648_;
 wire _0649_;
 wire _0650_;
 wire _0651_;
 wire _0652_;
 wire _0653_;
 wire _0654_;
 wire _0655_;
 wire _0656_;
 wire _0657_;
 wire _0658_;
 wire _0659_;
 wire _0660_;
 wire _0661_;
 wire _0662_;
 wire _0663_;
 wire _0664_;
 wire _0665_;
 wire _0666_;
 wire _0667_;
 wire _0668_;
 wire _0669_;
 wire _0670_;
 wire _0671_;
 wire _0672_;
 wire _0673_;
 wire _0674_;
 wire _0675_;
 wire _0676_;
 wire _0677_;
 wire _0678_;
 wire _0679_;
 wire _0680_;
 wire _0681_;
 wire _0682_;
 wire _0683_;
 wire _0684_;
 wire _0685_;
 wire _0686_;
 wire _0687_;
 wire _0688_;
 wire _0689_;
 wire _0690_;
 wire _0691_;
 wire _0692_;
 wire _0693_;
 wire _0694_;
 wire _0695_;
 wire _0696_;
 wire _0697_;
 wire _0698_;
 wire _0699_;
 wire _0700_;
 wire _0701_;
 wire _0702_;
 wire _0703_;
 wire _0704_;
 wire _0705_;
 wire _0706_;
 wire _0707_;
 wire _0708_;
 wire _0709_;
 wire _0710_;
 wire _0711_;
 wire _0712_;
 wire _0713_;
 wire _0714_;
 wire _0715_;
 wire _0716_;
 wire _0717_;
 wire _0718_;
 wire _0719_;
 wire _0720_;
 wire _0721_;
 wire _0722_;
 wire _0723_;
 wire _0724_;
 wire _0725_;
 wire _0726_;
 wire _0727_;
 wire _0728_;
 wire _0729_;
 wire _0730_;
 wire _0731_;
 wire _0732_;
 wire _0733_;
 wire _0734_;
 wire _0735_;
 wire _0736_;
 wire _0737_;
 wire _0738_;
 wire _0739_;
 wire _0740_;
 wire _0741_;
 wire _0742_;
 wire _0743_;
 wire _0744_;
 wire _0745_;
 wire _0746_;
 wire _0747_;
 wire _0748_;
 wire _0749_;
 wire _0750_;
 wire _0751_;
 wire _0752_;
 wire _0753_;
 wire _0754_;
 wire _0755_;
 wire _0756_;
 wire _0757_;
 wire _0758_;
 wire _0759_;
 wire _0760_;
 wire _0761_;
 wire _0762_;
 wire _0763_;
 wire _0764_;
 wire _0765_;
 wire _0766_;
 wire _0767_;
 wire _0768_;
 wire _0769_;
 wire _0770_;
 wire _0771_;
 wire _0772_;
 wire _0773_;
 wire _0774_;
 wire _0775_;
 wire _0776_;
 wire _0777_;
 wire _0778_;
 wire _0779_;
 wire _0780_;
 wire _0781_;
 wire _0782_;
 wire _0783_;
 wire _0784_;
 wire _0785_;
 wire _0786_;
 wire _0787_;
 wire _0788_;
 wire _0789_;
 wire _0790_;
 wire _0791_;
 wire _0792_;
 wire _0793_;
 wire _0794_;
 wire _0795_;
 wire _0796_;
 wire _0797_;
 wire _0798_;
 wire _0799_;
 wire _0800_;
 wire _0801_;
 wire _0802_;
 wire _0803_;
 wire _0804_;
 wire _0805_;
 wire _0806_;
 wire _0807_;
 wire _0808_;
 wire _0809_;
 wire _0810_;
 wire _0811_;
 wire _0812_;
 wire _0813_;
 wire _0814_;
 wire _0815_;
 wire _0816_;
 wire _0817_;
 wire _0818_;
 wire _0819_;
 wire _0820_;
 wire _0821_;
 wire _0822_;
 wire _0823_;
 wire _0824_;
 wire _0825_;
 wire _0826_;
 wire _0827_;
 wire _0828_;
 wire _0829_;
 wire _0830_;
 wire _0831_;
 wire _0832_;
 wire _0833_;
 wire _0834_;
 wire _0835_;
 wire _0836_;
 wire _0837_;
 wire _0838_;
 wire _0839_;
 wire _0840_;
 wire _0841_;
 wire _0842_;
 wire _0843_;
 wire _0844_;
 wire _0845_;
 wire _0846_;
 wire _0847_;
 wire _0848_;
 wire _0849_;
 wire _0850_;
 wire _0851_;
 wire _0852_;
 wire _0853_;
 wire _0854_;
 wire _0855_;
 wire _0856_;
 wire _0857_;
 wire _0858_;
 wire _0859_;
 wire _0860_;
 wire _0861_;
 wire _0862_;
 wire _0863_;
 wire _0864_;
 wire _0865_;
 wire _0866_;
 wire _0867_;
 wire _0868_;
 wire _0869_;
 wire _0870_;
 wire _0871_;
 wire _0872_;
 wire _0873_;
 wire _0874_;
 wire _0875_;
 wire _0876_;
 wire _0877_;
 wire _0878_;
 wire _0879_;
 wire _0880_;
 wire _0881_;
 wire _0882_;
 wire _0883_;
 wire _0884_;
 wire _0885_;
 wire _0886_;
 wire _0887_;
 wire _0888_;
 wire _0889_;
 wire _0890_;
 wire _0891_;
 wire _0892_;
 wire _0893_;
 wire _0894_;
 wire _0895_;
 wire _0896_;
 wire _0897_;
 wire _0898_;
 wire _0899_;
 wire _0900_;
 wire _0901_;
 wire _0902_;
 wire _0903_;
 wire _0904_;
 wire _0905_;
 wire _0906_;
 wire _0907_;
 wire _0908_;
 wire _0909_;
 wire _0910_;
 wire _0911_;
 wire _0912_;
 wire _0913_;
 wire _0914_;
 wire _0915_;
 wire _0916_;
 wire _0917_;
 wire _0918_;
 wire _0919_;
 wire _0920_;
 wire _0921_;
 wire _0922_;
 wire _0923_;
 wire _0924_;
 wire _0925_;
 wire _0926_;
 wire _0927_;
 wire _0928_;
 wire _0929_;
 wire _0930_;
 wire _0931_;
 wire _0932_;
 wire _0933_;
 wire _0934_;
 wire _0935_;
 wire _0936_;
 wire _0937_;
 wire _0938_;
 wire _0939_;
 wire _0940_;
 wire _0941_;
 wire _0942_;
 wire _0943_;
 wire _0944_;
 wire _0945_;
 wire _0946_;
 wire _0947_;
 wire _0948_;
 wire _0949_;
 wire _0950_;
 wire _0951_;
 wire _0952_;
 wire _0953_;
 wire _0954_;
 wire _0955_;
 wire _0956_;
 wire _0957_;
 wire _0958_;
 wire _0959_;
 wire _0960_;
 wire _0961_;
 wire _0962_;
 wire _0963_;
 wire _0964_;
 wire _0965_;
 wire _0966_;
 wire _0967_;
 wire _0968_;
 wire _0969_;
 wire _0970_;
 wire _0971_;
 wire _0972_;
 wire _0973_;
 wire _0974_;
 wire _0975_;
 wire _0976_;
 wire _0977_;
 wire _0978_;
 wire _0979_;
 wire _0980_;
 wire _0981_;
 wire _0982_;
 wire _0983_;
 wire _0984_;
 wire _0985_;
 wire _0986_;
 wire _0987_;
 wire _0988_;
 wire _0989_;
 wire _0990_;
 wire _0991_;
 wire _0992_;
 wire _0993_;
 wire _0994_;
 wire _0995_;
 wire _0996_;
 wire _0997_;
 wire _0998_;
 wire _0999_;
 wire _1000_;
 wire _1001_;
 wire _1002_;
 wire _1003_;
 wire _1004_;
 wire _1005_;
 wire _1006_;
 wire _1007_;
 wire _1008_;
 wire _1009_;
 wire _1010_;
 wire _1011_;
 wire _1012_;
 wire _1013_;
 wire _1014_;
 wire _1015_;
 wire _1016_;
 wire _1017_;
 wire _1018_;
 wire _1019_;
 wire _1020_;
 wire _1021_;
 wire _1022_;
 wire _1023_;
 wire _1024_;
 wire _1025_;
 wire _1026_;
 wire _1027_;
 wire _1028_;
 wire _1029_;
 wire _1030_;
 wire _1031_;
 wire _1032_;
 wire _1033_;
 wire _1034_;
 wire _1035_;
 wire _1036_;
 wire _1037_;
 wire _1038_;
 wire _1039_;
 wire _1040_;
 wire _1041_;
 wire _1042_;
 wire _1043_;
 wire _1044_;
 wire _1045_;
 wire _1046_;
 wire _1047_;
 wire _1048_;
 wire _1049_;
 wire _1050_;
 wire _1051_;
 wire _1052_;
 wire _1053_;
 wire _1054_;
 wire _1055_;
 wire _1056_;
 wire _1057_;
 wire _1058_;
 wire _1059_;
 wire _1060_;
 wire _1061_;
 wire _1062_;
 wire _1063_;
 wire _1064_;
 wire _1065_;
 wire _1066_;
 wire _1067_;
 wire _1068_;
 wire _1069_;
 wire _1070_;
 wire _1071_;
 wire _1072_;
 wire _1073_;
 wire _1074_;
 wire _1075_;
 wire _1076_;
 wire _1077_;
 wire _1078_;
 wire _1079_;
 wire _1080_;
 wire _1081_;
 wire _1082_;
 wire _1083_;
 wire _1084_;
 wire _1085_;
 wire _1086_;
 wire _1087_;
 wire _1088_;
 wire _1089_;
 wire _1090_;
 wire _1091_;
 wire _1092_;
 wire _1093_;
 wire _1094_;
 wire _1095_;
 wire _1096_;
 wire _1097_;
 wire _1098_;
 wire _1099_;
 wire _1100_;
 wire _1101_;
 wire _1102_;
 wire _1103_;
 wire _1104_;
 wire _1105_;
 wire _1106_;
 wire _1107_;
 wire _1108_;
 wire _1109_;
 wire _1110_;
 wire _1111_;
 wire _1112_;
 wire _1113_;
 wire _1114_;
 wire _1115_;
 wire _1116_;
 wire _1117_;
 wire _1118_;
 wire _1119_;
 wire _1120_;
 wire _1121_;
 wire _1122_;
 wire _1123_;
 wire _1124_;
 wire _1125_;
 wire _1126_;
 wire _1127_;
 wire _1128_;
 wire _1129_;
 wire _1130_;
 wire _1131_;
 wire _1132_;
 wire _1133_;
 wire _1134_;
 wire _1135_;
 wire _1136_;
 wire _1137_;
 wire _1138_;
 wire _1139_;
 wire _1140_;
 wire _1141_;
 wire _1142_;
 wire _1143_;
 wire _1144_;
 wire _1145_;
 wire _1146_;
 wire _1147_;
 wire _1148_;
 wire _1149_;
 wire _1150_;
 wire _1151_;
 wire _1152_;
 wire _1153_;
 wire _1154_;
 wire _1155_;
 wire _1156_;
 wire _1157_;
 wire _1158_;
 wire _1159_;
 wire _1160_;
 wire _1161_;
 wire _1162_;
 wire _1163_;
 wire _1164_;
 wire _1165_;
 wire _1166_;
 wire _1167_;
 wire _1168_;
 wire _1169_;
 wire _1170_;
 wire _1171_;
 wire _1172_;
 wire _1173_;
 wire _1174_;
 wire _1175_;
 wire _1176_;
 wire _1177_;
 wire _1178_;
 wire _1179_;
 wire _1180_;
 wire _1181_;
 wire _1182_;
 wire _1183_;
 wire _1184_;
 wire _1185_;
 wire _1186_;
 wire _1187_;
 wire _1188_;
 wire _1189_;
 wire _1190_;
 wire _1191_;
 wire _1192_;
 wire _1193_;
 wire _1194_;
 wire _1195_;
 wire _1196_;
 wire _1197_;
 wire _1198_;
 wire _1199_;
 wire _1200_;
 wire _1201_;
 wire _1202_;
 wire _1203_;
 wire _1204_;
 wire _1205_;
 wire _1206_;
 wire _1207_;
 wire _1208_;
 wire _1209_;
 wire _1210_;
 wire _1211_;
 wire _1212_;
 wire _1213_;
 wire _1214_;
 wire _1215_;
 wire _1216_;
 wire _1217_;
 wire _1218_;
 wire _1219_;
 wire _1220_;
 wire _1221_;
 wire _1222_;
 wire _1223_;
 wire _1224_;
 wire _1225_;
 wire _1226_;
 wire _1227_;
 wire _1228_;
 wire _1229_;
 wire _1230_;
 wire _1231_;
 wire _1232_;
 wire _1233_;
 wire _1234_;
 wire _1235_;
 wire _1236_;
 wire _1237_;
 wire _1238_;
 wire _1239_;
 wire _1240_;
 wire _1241_;
 wire _1242_;
 wire _1243_;
 wire _1244_;
 wire _1245_;
 wire _1246_;
 wire _1247_;
 wire _1248_;
 wire _1249_;
 wire _1250_;
 wire _1251_;
 wire _1252_;
 wire _1253_;
 wire _1254_;
 wire _1255_;
 wire _1256_;
 wire _1257_;
 wire _1258_;
 wire _1259_;
 wire _1260_;
 wire _1261_;
 wire _1262_;
 wire _1263_;
 wire _1264_;
 wire _1265_;
 wire _1266_;
 wire _1267_;
 wire _1268_;
 wire _1269_;
 wire _1270_;
 wire _1271_;
 wire _1272_;
 wire _1273_;
 wire _1274_;
 wire _1275_;
 wire _1276_;
 wire _1277_;
 wire _1278_;
 wire _1279_;
 wire _1280_;
 wire _1281_;
 wire _1282_;
 wire _1283_;
 wire _1284_;
 wire _1285_;
 wire _1286_;
 wire _1287_;
 wire _1288_;
 wire _1289_;
 wire _1290_;
 wire _1291_;
 wire _1292_;
 wire _1293_;
 wire _1294_;
 wire _1295_;
 wire _1296_;
 wire _1297_;
 wire _1298_;
 wire _1299_;
 wire _1300_;
 wire _1301_;
 wire _1302_;
 wire _1303_;
 wire _1304_;
 wire _1305_;
 wire _1306_;
 wire _1307_;
 wire _1308_;
 wire _1309_;
 wire _1310_;
 wire _1311_;
 wire _1312_;
 wire _1313_;
 wire _1314_;
 wire _1315_;
 wire _1316_;
 wire _1317_;
 wire _1318_;
 wire _1319_;
 wire _1320_;
 wire _1321_;
 wire _1322_;
 wire _1323_;
 wire _1324_;
 wire _1325_;
 wire _1326_;
 wire _1327_;
 wire _1328_;
 wire _1329_;
 wire _1330_;
 wire _1331_;
 wire _1332_;
 wire _1333_;
 wire _1334_;
 wire _1335_;
 wire _1336_;
 wire _1337_;
 wire _1338_;
 wire _1339_;
 wire _1340_;
 wire _1341_;
 wire _1342_;
 wire _1343_;
 wire _1344_;
 wire _1345_;
 wire _1346_;
 wire _1347_;
 wire _1348_;
 wire _1349_;
 wire _1350_;
 wire _1351_;
 wire _1352_;
 wire _1353_;
 wire _1354_;
 wire _1355_;
 wire _1356_;
 wire _1357_;
 wire _1358_;
 wire _1359_;
 wire _1360_;
 wire _1361_;
 wire _1362_;
 wire _1363_;
 wire _1364_;
 wire _1365_;
 wire _1366_;
 wire _1367_;
 wire _1368_;
 wire _1369_;
 wire _1370_;
 wire _1371_;
 wire _1372_;
 wire _1373_;
 wire _1374_;
 wire _1375_;
 wire _1376_;
 wire _1377_;
 wire _1378_;
 wire _1379_;
 wire _1380_;
 wire _1381_;
 wire _1382_;
 wire _1383_;
 wire _1384_;
 wire _1385_;
 wire _1386_;
 wire _1387_;
 wire _1388_;
 wire _1389_;
 wire _1390_;
 wire _1391_;
 wire _1392_;
 wire _1393_;
 wire _1394_;
 wire _1395_;
 wire _1396_;
 wire _1397_;
 wire _1398_;
 wire _1399_;
 wire _1400_;
 wire _1401_;
 wire _1402_;
 wire _1403_;
 wire _1404_;
 wire _1405_;
 wire _1406_;
 wire _1407_;
 wire _1408_;
 wire _1409_;
 wire _1410_;
 wire _1411_;
 wire _1412_;
 wire _1413_;
 wire _1414_;
 wire _1415_;
 wire _1416_;
 wire _1417_;
 wire _1418_;
 wire _1419_;
 wire _1420_;
 wire _1421_;
 wire _1422_;
 wire _1423_;
 wire _1424_;
 wire _1425_;
 wire _1426_;
 wire _1427_;
 wire _1428_;
 wire _1429_;
 wire _1430_;
 wire _1431_;
 wire _1432_;
 wire _1433_;
 wire _1434_;
 wire _1435_;
 wire _1436_;
 wire _1437_;
 wire _1438_;
 wire _1439_;
 wire _1440_;
 wire _1441_;
 wire _1442_;
 wire _1443_;
 wire _1444_;
 wire _1445_;
 wire _1446_;
 wire _1447_;
 wire _1448_;
 wire _1449_;
 wire _1450_;
 wire _1451_;
 wire _1452_;
 wire _1453_;
 wire _1454_;
 wire _1455_;
 wire _1456_;
 wire _1457_;
 wire _1458_;
 wire _1459_;
 wire _1460_;
 wire _1461_;
 wire _1462_;
 wire _1463_;
 wire _1464_;
 wire _1465_;
 wire _1466_;
 wire _1467_;
 wire _1468_;
 wire _1469_;
 wire _1470_;
 wire _1471_;
 wire _1472_;
 wire _1473_;
 wire _1474_;
 wire _1475_;
 wire _1476_;
 wire _1477_;
 wire _1478_;
 wire _1479_;
 wire _1480_;
 wire _1481_;
 wire _1482_;
 wire _1483_;
 wire _1484_;
 wire _1485_;
 wire _1486_;
 wire _1487_;
 wire _1488_;
 wire _1489_;
 wire _1490_;
 wire _1491_;
 wire _1492_;
 wire _1493_;
 wire _1494_;
 wire _1495_;
 wire _1496_;
 wire _1497_;
 wire _1498_;
 wire _1499_;
 wire _1500_;
 wire _1501_;
 wire _1502_;
 wire _1503_;
 wire _1504_;
 wire _1505_;
 wire _1506_;
 wire _1507_;
 wire _1508_;
 wire _1509_;
 wire _1510_;
 wire _1511_;
 wire _1512_;
 wire _1513_;
 wire _1514_;
 wire _1515_;
 wire _1516_;
 wire _1517_;
 wire _1518_;
 wire _1519_;
 wire _1520_;
 wire _1521_;
 wire _1522_;
 wire _1523_;
 wire _1524_;
 wire _1525_;
 wire _1526_;
 wire _1527_;
 wire _1528_;
 wire _1529_;
 wire _1530_;
 wire _1531_;
 wire _1532_;
 wire _1533_;
 wire _1534_;
 wire _1535_;
 wire _1536_;
 wire _1537_;
 wire _1538_;
 wire _1539_;
 wire _1540_;
 wire _1541_;
 wire _1542_;
 wire _1543_;
 wire _1544_;
 wire _1545_;
 wire _1546_;
 wire _1547_;
 wire _1548_;
 wire _1549_;
 wire _1550_;
 wire _1551_;
 wire _1552_;
 wire _1553_;
 wire _1554_;
 wire _1555_;
 wire _1556_;
 wire _1557_;
 wire _1558_;
 wire _1559_;
 wire _1560_;
 wire _1561_;
 wire _1562_;
 wire _1563_;
 wire _1564_;
 wire _1565_;
 wire _1566_;
 wire _1567_;
 wire _1568_;
 wire _1569_;
 wire _1570_;
 wire _1571_;
 wire _1572_;
 wire _1573_;
 wire _1574_;
 wire _1575_;
 wire _1576_;
 wire _1577_;
 wire _1578_;
 wire _1579_;
 wire _1580_;
 wire _1581_;
 wire _1582_;
 wire _1583_;
 wire _1584_;
 wire _1585_;
 wire _1586_;
 wire _1587_;
 wire _1588_;
 wire _1589_;
 wire _1590_;
 wire _1591_;
 wire _1592_;
 wire _1593_;
 wire _1594_;
 wire _1595_;
 wire _1596_;
 wire _1597_;
 wire _1598_;
 wire _1599_;
 wire _1600_;
 wire _1601_;
 wire _1602_;
 wire _1603_;
 wire _1604_;
 wire _1605_;
 wire _1606_;
 wire _1607_;
 wire _1608_;
 wire _1609_;
 wire _1610_;
 wire _1611_;
 wire _1612_;
 wire _1613_;
 wire _1614_;
 wire _1615_;
 wire _1616_;
 wire _1617_;
 wire _1618_;
 wire _1619_;
 wire _1620_;
 wire _1621_;
 wire _1622_;
 wire _1623_;
 wire _1624_;
 wire _1625_;
 wire _1626_;
 wire _1627_;
 wire _1628_;
 wire _1629_;
 wire _1630_;
 wire _1631_;
 wire _1632_;
 wire _1633_;
 wire _1634_;
 wire _1635_;
 wire _1636_;
 wire _1637_;
 wire _1638_;
 wire _1639_;
 wire _1640_;
 wire _1641_;
 wire _1642_;
 wire _1643_;
 wire _1644_;
 wire _1645_;
 wire _1646_;
 wire _1647_;
 wire _1648_;
 wire _1649_;
 wire _1650_;
 wire _1651_;
 wire _1652_;
 wire _1653_;
 wire _1654_;
 wire _1655_;
 wire _1656_;
 wire _1657_;
 wire _1658_;
 wire _1659_;
 wire _1660_;
 wire _1661_;
 wire _1662_;
 wire _1663_;
 wire _1664_;
 wire _1665_;
 wire _1666_;
 wire _1667_;
 wire _1668_;
 wire _1669_;
 wire _1670_;
 wire _1671_;
 wire _1672_;
 wire _1673_;
 wire _1674_;
 wire _1675_;
 wire _1676_;
 wire _1677_;
 wire _1678_;
 wire _1679_;
 wire _1680_;
 wire _1681_;
 wire _1682_;
 wire _1683_;
 wire _1684_;
 wire _1685_;
 wire _1686_;
 wire _1687_;
 wire _1688_;
 wire _1689_;
 wire _1690_;
 wire _1691_;
 wire _1692_;
 wire _1693_;
 wire _1694_;
 wire _1695_;
 wire _1696_;
 wire _1697_;
 wire _1698_;
 wire _1699_;
 wire _1700_;
 wire _1701_;
 wire _1702_;
 wire _1703_;
 wire _1704_;
 wire _1705_;
 wire _1706_;
 wire _1707_;
 wire _1708_;
 wire _1709_;
 wire _1710_;
 wire _1711_;
 wire _1712_;
 wire _1713_;
 wire _1714_;
 wire _1715_;
 wire _1716_;
 wire _1717_;
 wire _1718_;
 wire _1719_;
 wire _1720_;
 wire _1721_;
 wire _1722_;
 wire _1723_;
 wire _1724_;
 wire _1725_;
 wire _1726_;
 wire _1727_;
 wire _1728_;
 wire _1729_;
 wire _1730_;
 wire _1731_;
 wire _1732_;
 wire _1733_;
 wire _1734_;
 wire _1735_;
 wire _1736_;
 wire _1737_;
 wire _1738_;
 wire _1739_;
 wire _1740_;
 wire _1741_;
 wire _1742_;
 wire _1743_;
 wire _1744_;
 wire _1745_;
 wire _1746_;
 wire _1747_;
 wire _1748_;
 wire _1749_;
 wire _1750_;
 wire _1751_;
 wire _1752_;
 wire _1753_;
 wire _1754_;
 wire _1755_;
 wire _1756_;
 wire _1757_;
 wire _1758_;
 wire _1759_;
 wire _1760_;
 wire _1761_;
 wire _1762_;
 wire _1763_;
 wire _1764_;
 wire _1765_;
 wire _1766_;
 wire _1767_;
 wire _1768_;
 wire _1769_;
 wire _1770_;
 wire _1771_;
 wire _1772_;
 wire _1773_;
 wire _1774_;
 wire _1775_;
 wire _1776_;
 wire _1777_;
 wire _1778_;
 wire _1779_;
 wire _1780_;
 wire _1781_;
 wire _1782_;
 wire _1783_;
 wire _1784_;
 wire _1785_;
 wire _1786_;
 wire _1787_;
 wire _1788_;
 wire _1789_;
 wire _1790_;
 wire _1791_;
 wire _1792_;
 wire _1793_;
 wire _1794_;
 wire _1795_;
 wire _1796_;
 wire _1797_;
 wire _1798_;
 wire _1799_;
 wire _1800_;
 wire _1801_;
 wire _1802_;
 wire _1803_;
 wire _1804_;
 wire _1805_;
 wire _1806_;
 wire _1807_;
 wire _1808_;
 wire _1809_;
 wire _1810_;
 wire _1811_;
 wire _1812_;
 wire _1813_;
 wire _1814_;
 wire _1815_;
 wire _1816_;
 wire _1817_;
 wire _1818_;
 wire _1819_;
 wire _1820_;
 wire _1821_;
 wire _1822_;
 wire _1823_;
 wire _1824_;
 wire _1825_;
 wire _1826_;
 wire _1827_;
 wire _1828_;
 wire _1829_;
 wire _1830_;
 wire _1831_;
 wire _1832_;
 wire _1833_;
 wire _1834_;
 wire _1835_;
 wire _1836_;
 wire _1837_;
 wire _1838_;
 wire _1839_;
 wire _1840_;
 wire _1841_;
 wire _1842_;
 wire _1843_;
 wire _1844_;
 wire _1845_;
 wire _1846_;
 wire _1847_;
 wire _1848_;
 wire _1849_;
 wire _1850_;
 wire _1851_;
 wire _1852_;
 wire _1853_;
 wire _1854_;
 wire _1855_;
 wire _1856_;
 wire _1857_;
 wire _1858_;
 wire _1859_;
 wire _1860_;
 wire _1861_;
 wire _1862_;
 wire _1863_;
 wire _1864_;
 wire _1865_;
 wire _1866_;
 wire _1867_;
 wire _1868_;
 wire _1869_;
 wire _1870_;
 wire _1871_;
 wire _1872_;
 wire _1873_;
 wire _1874_;
 wire _1875_;
 wire _1876_;
 wire _1877_;
 wire _1878_;
 wire _1879_;
 wire _1880_;
 wire _1881_;
 wire _1882_;
 wire _1883_;
 wire _1884_;
 wire _1885_;
 wire _1886_;
 wire _1887_;
 wire _1888_;
 wire _1889_;
 wire _1890_;
 wire _1891_;
 wire _1892_;
 wire _1893_;
 wire _1894_;
 wire _1895_;
 wire _1896_;
 wire _1897_;
 wire _1898_;
 wire _1899_;
 wire _1900_;
 wire _1901_;
 wire _1902_;
 wire _1903_;
 wire _1904_;
 wire _1905_;
 wire _1906_;
 wire _1907_;
 wire _1908_;
 wire _1909_;
 wire _1910_;
 wire _1911_;
 wire _1912_;
 wire _1913_;
 wire _1914_;
 wire _1915_;
 wire _1916_;
 wire _1917_;
 wire _1918_;
 wire _1919_;
 wire _1920_;
 wire _1921_;
 wire _1922_;
 wire _1923_;
 wire _1924_;
 wire _1925_;
 wire _1926_;
 wire _1927_;
 wire _1928_;
 wire _1929_;
 wire _1930_;
 wire _1931_;
 wire _1932_;
 wire _1933_;
 wire _1934_;
 wire _1935_;
 wire _1936_;
 wire _1937_;
 wire _1938_;
 wire _1939_;
 wire _1940_;
 wire _1941_;
 wire _1942_;
 wire _1943_;
 wire _1944_;
 wire _1945_;
 wire _1946_;
 wire _1947_;
 wire _1948_;
 wire _1949_;
 wire _1950_;
 wire _1951_;
 wire _1952_;
 wire _1953_;
 wire _1954_;
 wire _1955_;
 wire _1956_;
 wire _1957_;
 wire _1958_;
 wire _1959_;
 wire _1960_;
 wire _1961_;
 wire _1962_;
 wire _1963_;
 wire _1964_;
 wire _1965_;
 wire _1966_;
 wire _1967_;
 wire _1968_;
 wire _1969_;
 wire _1970_;
 wire _1971_;
 wire _1972_;
 wire _1973_;
 wire _1974_;
 wire _1975_;
 wire _1976_;
 wire _1977_;
 wire _1978_;
 wire _1979_;
 wire _1980_;
 wire _1981_;
 wire _1982_;
 wire _1983_;
 wire _1984_;
 wire _1985_;
 wire _1986_;
 wire _1987_;
 wire _1988_;
 wire _1989_;
 wire _1990_;
 wire _1991_;
 wire _1992_;
 wire _1993_;
 wire _1994_;
 wire _1995_;
 wire _1996_;
 wire _1997_;
 wire _1998_;
 wire _1999_;
 wire _2000_;
 wire _2001_;
 wire _2002_;
 wire _2003_;
 wire _2004_;
 wire _2005_;
 wire _2006_;
 wire _2007_;
 wire _2008_;
 wire _2009_;
 wire _2010_;
 wire _2011_;
 wire _2012_;
 wire _2013_;
 wire _2014_;
 wire _2015_;
 wire _2016_;
 wire _2017_;
 wire _2018_;
 wire _2019_;
 wire _2020_;
 wire _2021_;
 wire _2022_;
 wire _2023_;
 wire _2024_;
 wire _2025_;
 wire _2026_;
 wire _2027_;
 wire _2028_;
 wire _2029_;
 wire _2030_;
 wire _2031_;
 wire _2032_;
 wire _2033_;
 wire _2034_;
 wire _2035_;
 wire _2036_;
 wire _2037_;
 wire _2038_;
 wire _2039_;
 wire _2040_;
 wire _2041_;
 wire _2042_;
 wire _2043_;
 wire _2044_;
 wire _2045_;
 wire _2046_;
 wire _2047_;
 wire _2048_;
 wire _2049_;
 wire _2050_;
 wire _2051_;
 wire _2052_;
 wire _2053_;
 wire _2054_;
 wire _2055_;
 wire _2056_;
 wire _2057_;
 wire _2058_;
 wire _2059_;
 wire _2060_;
 wire _2061_;
 wire _2062_;
 wire _2063_;
 wire _2064_;
 wire _2065_;
 wire _2066_;
 wire _2067_;
 wire _2068_;
 wire _2069_;
 wire _2070_;
 wire _2071_;
 wire _2072_;
 wire _2073_;
 wire _2074_;
 wire _2075_;
 wire _2076_;
 wire _2077_;
 wire _2078_;
 wire _2079_;
 wire _2080_;
 wire _2081_;
 wire _2082_;
 wire _2083_;
 wire _2084_;
 wire _2085_;
 wire _2086_;
 wire _2087_;
 wire _2088_;
 wire _2089_;
 wire _2090_;
 wire _2091_;
 wire _2092_;
 wire _2093_;
 wire _2094_;
 wire _2095_;
 wire _2096_;
 wire _2097_;
 wire _2098_;
 wire _2099_;
 wire _2100_;
 wire _2101_;
 wire _2102_;
 wire _2103_;
 wire _2104_;
 wire _2105_;
 wire _2106_;
 wire _2107_;
 wire _2108_;
 wire _2109_;
 wire _2110_;
 wire _2111_;
 wire _2112_;
 wire _2113_;
 wire _2114_;
 wire _2115_;
 wire _2116_;
 wire _2117_;
 wire _2118_;
 wire _2119_;
 wire _2120_;
 wire _2121_;
 wire _2122_;
 wire _2123_;
 wire _2124_;
 wire _2125_;
 wire _2126_;
 wire _2127_;
 wire _2128_;
 wire _2129_;
 wire _2130_;
 wire _2131_;
 wire _2132_;
 wire _2133_;
 wire _2134_;
 wire _2135_;
 wire _2136_;
 wire _2137_;
 wire _2138_;
 wire _2139_;
 wire _2140_;
 wire _2141_;
 wire _2142_;
 wire _2143_;
 wire _2144_;
 wire _2145_;
 wire _2146_;
 wire _2147_;
 wire _2148_;
 wire _2149_;
 wire _2150_;
 wire _2151_;
 wire _2152_;
 wire _2153_;
 wire _2154_;
 wire _2155_;
 wire _2156_;
 wire _2157_;
 wire _2158_;
 wire _2159_;
 wire _2160_;
 wire _2161_;
 wire _2162_;
 wire _2163_;
 wire _2164_;
 wire _2165_;
 wire _2166_;
 wire _2167_;
 wire _2168_;
 wire _2169_;
 wire _2170_;
 wire _2171_;
 wire _2172_;
 wire _2173_;
 wire _2174_;
 wire _2175_;
 wire _2176_;
 wire _2177_;
 wire _2178_;
 wire _2179_;
 wire _2180_;
 wire _2181_;
 wire _2182_;
 wire _2183_;
 wire _2184_;
 wire _2185_;
 wire _2186_;
 wire _2187_;
 wire _2188_;
 wire _2189_;
 wire _2190_;
 wire _2191_;
 wire _2192_;
 wire _2193_;
 wire _2194_;
 wire _2195_;
 wire _2196_;
 wire _2197_;
 wire _2198_;
 wire _2199_;
 wire _2200_;
 wire _2201_;
 wire _2202_;
 wire _2203_;
 wire _2204_;
 wire _2205_;
 wire _2206_;
 wire _2207_;
 wire _2208_;
 wire _2209_;
 wire _2210_;
 wire _2211_;
 wire _2212_;
 wire _2213_;
 wire _2214_;
 wire _2215_;
 wire _2216_;
 wire _2217_;
 wire _2218_;
 wire _2219_;
 wire _2220_;
 wire _2221_;
 wire _2222_;
 wire _2223_;
 wire _2224_;
 wire _2225_;
 wire _2226_;
 wire _2227_;
 wire _2228_;
 wire _2229_;
 wire _2230_;
 wire _2231_;
 wire _2232_;
 wire _2233_;
 wire _2234_;
 wire _2235_;
 wire _2236_;
 wire _2237_;
 wire _2238_;
 wire _2239_;
 wire _2240_;
 wire _2241_;
 wire _2242_;
 wire _2243_;
 wire _2244_;
 wire _2245_;
 wire _2246_;
 wire _2247_;
 wire _2248_;
 wire _2249_;
 wire _2250_;
 wire _2251_;
 wire _2252_;
 wire _2253_;
 wire _2254_;
 wire _2255_;
 wire _2256_;
 wire _2257_;
 wire _2258_;
 wire _2259_;
 wire _2260_;
 wire _2261_;
 wire _2262_;
 wire _2263_;
 wire _2264_;
 wire _2265_;
 wire _2266_;
 wire _2267_;
 wire _2268_;
 wire _2269_;
 wire _2270_;
 wire _2271_;
 wire _2272_;
 wire _2273_;
 wire _2274_;
 wire _2275_;
 wire _2276_;
 wire _2277_;
 wire _2278_;
 wire _2279_;
 wire _2280_;
 wire _2281_;
 wire _2282_;
 wire _2283_;
 wire _2284_;
 wire _2285_;
 wire _2286_;
 wire _2287_;
 wire _2288_;
 wire _2289_;
 wire _2290_;
 wire _2291_;
 wire _2292_;
 wire _2293_;
 wire _2294_;
 wire _2295_;
 wire _2296_;
 wire _2297_;
 wire _2298_;
 wire _2299_;
 wire _2300_;
 wire _2301_;
 wire _2302_;
 wire _2303_;
 wire _2304_;
 wire _2305_;
 wire _2306_;
 wire _2307_;
 wire _2308_;
 wire _2309_;
 wire _2310_;
 wire _2311_;
 wire _2312_;
 wire _2313_;
 wire _2314_;
 wire _2315_;
 wire _2316_;
 wire _2317_;
 wire _2318_;
 wire _2319_;
 wire _2320_;
 wire _2321_;
 wire _2322_;
 wire _2323_;
 wire _2324_;
 wire _2325_;
 wire _2326_;
 wire _2327_;
 wire _2328_;
 wire _2329_;
 wire _2330_;
 wire _2331_;
 wire _2332_;
 wire _2333_;
 wire _2334_;
 wire _2335_;
 wire _2336_;
 wire _2337_;
 wire _2338_;
 wire _2339_;
 wire _2340_;
 wire _2341_;
 wire _2342_;
 wire _2343_;
 wire _2344_;
 wire _2345_;
 wire _2346_;
 wire _2347_;
 wire _2348_;
 wire _2349_;
 wire _2350_;
 wire _2351_;
 wire _2352_;
 wire _2353_;
 wire _2354_;
 wire _2355_;
 wire _2356_;
 wire _2357_;
 wire _2358_;
 wire _2359_;
 wire _2360_;
 wire _2361_;
 wire _2362_;
 wire _2363_;
 wire _2364_;
 wire _2365_;
 wire _2366_;
 wire _2367_;
 wire _2368_;
 wire _2369_;
 wire _2370_;
 wire _2371_;
 wire _2372_;
 wire _2373_;
 wire _2374_;
 wire _2375_;
 wire _2376_;
 wire _2377_;
 wire _2378_;
 wire _2379_;
 wire _2380_;
 wire _2381_;
 wire _2382_;
 wire _2383_;
 wire _2384_;
 wire _2385_;
 wire _2386_;
 wire _2387_;
 wire _2388_;
 wire _2389_;
 wire _2390_;
 wire _2391_;
 wire _2392_;
 wire _2393_;
 wire _2394_;
 wire _2395_;
 wire _2396_;
 wire _2397_;
 wire _2398_;
 wire _2399_;
 wire _2400_;
 wire _2401_;
 wire _2402_;
 wire _2403_;
 wire _2404_;
 wire _2405_;
 wire _2406_;
 wire _2407_;
 wire _2408_;
 wire _2409_;
 wire _2410_;
 wire _2411_;
 wire _2412_;
 wire _2413_;
 wire _2414_;
 wire _2415_;
 wire _2416_;
 wire _2417_;
 wire _2418_;
 wire _2419_;
 wire _2420_;
 wire _2421_;
 wire _2422_;
 wire _2423_;
 wire _2424_;
 wire _2425_;
 wire _2426_;
 wire _2427_;
 wire _2428_;
 wire _2429_;
 wire _2430_;
 wire _2431_;
 wire _2432_;
 wire _2433_;
 wire _2434_;
 wire _2435_;
 wire _2436_;
 wire _2437_;
 wire _2438_;
 wire _2439_;
 wire _2440_;
 wire _2441_;
 wire _2442_;
 wire _2443_;
 wire _2444_;
 wire _2445_;
 wire _2446_;
 wire _2447_;
 wire _2448_;
 wire _2449_;
 wire _2450_;
 wire _2451_;
 wire _2452_;
 wire _2453_;
 wire _2454_;
 wire _2455_;
 wire _2456_;
 wire _2457_;
 wire _2458_;
 wire _2459_;
 wire _2460_;
 wire _2461_;
 wire net4;
 wire alarm_latch_hi;
 wire alarm_latch_lo;
 wire net5;
 wire alarm_valid;
 wire \br_addr[2] ;
 wire \br_addr[3] ;
 wire \br_addr[4] ;
 wire \br_addr[5] ;
 wire \br_addr[6] ;
 wire \br_addr[7] ;
 wire \br_addr[8] ;
 wire \br_data[0] ;
 wire \br_data[10] ;
 wire \br_data[11] ;
 wire \br_data[12] ;
 wire \br_data[13] ;
 wire \br_data[14] ;
 wire \br_data[15] ;
 wire \br_data[16] ;
 wire \br_data[17] ;
 wire \br_data[18] ;
 wire \br_data[19] ;
 wire \br_data[1] ;
 wire \br_data[20] ;
 wire \br_data[21] ;
 wire \br_data[22] ;
 wire \br_data[23] ;
 wire \br_data[2] ;
 wire \br_data[3] ;
 wire \br_data[4] ;
 wire \br_data[5] ;
 wire \br_data[6] ;
 wire \br_data[7] ;
 wire \br_data[8] ;
 wire \br_data[9] ;
 wire \br_state[0] ;
 wire \br_state[1] ;
 wire \br_state[2] ;
 wire ema_primed;
 wire ema_valid;
 wire \ema_x[10] ;
 wire \ema_x[11] ;
 wire \ema_x[12] ;
 wire \ema_x[13] ;
 wire \ema_x[4] ;
 wire \ema_x[5] ;
 wire \ema_x[6] ;
 wire \ema_x[7] ;
 wire \ema_x[8] ;
 wire \ema_x[9] ;
 wire \ema_y[0] ;
 wire \ema_y[10] ;
 wire \ema_y[11] ;
 wire \ema_y[12] ;
 wire \ema_y[13] ;
 wire \ema_y[14] ;
 wire \ema_y[15] ;
 wire \ema_y[1] ;
 wire \ema_y[2] ;
 wire \ema_y[3] ;
 wire \ema_y[4] ;
 wire \ema_y[5] ;
 wire \ema_y[6] ;
 wire \ema_y[7] ;
 wire \ema_y[8] ;
 wire \ema_y[9] ;
 wire f_filter_init;
 wire f_nack;
 wire f_range;
 wire f_sample_valid;
 wire f_timeout;
 wire have_stats;
 wire \hyst_q[10] ;
 wire \hyst_q[11] ;
 wire \hyst_q[4] ;
 wire \hyst_q[5] ;
 wire \hyst_q[6] ;
 wire \hyst_q[7] ;
 wire \hyst_q[8] ;
 wire \hyst_q[9] ;
 wire \i2c_addr[0] ;
 wire \i2c_addr[1] ;
 wire \i2c_addr[2] ;
 wire \i2c_addr[3] ;
 wire \i2c_addr[4] ;
 wire \i2c_addr[5] ;
 wire \i2c_addr[6] ;
 wire i2c_done;
 wire i2c_err_nack;
 wire i2c_err_timeout;
 wire \i2c_retry[0] ;
 wire \i2c_retry[1] ;
 wire \i2c_retry[2] ;
 wire \i2c_retry[3] ;
 wire \i2c_retry[4] ;
 wire \i2c_retry[5] ;
 wire \i2c_retry[6] ;
 wire \i2c_retry[7] ;
 wire i2c_start;
 wire \i2c_temp_word[10] ;
 wire \i2c_temp_word[11] ;
 wire \i2c_temp_word[12] ;
 wire \i2c_temp_word[13] ;
 wire \i2c_temp_word[14] ;
 wire \i2c_temp_word[15] ;
 wire \i2c_temp_word[4] ;
 wire \i2c_temp_word[5] ;
 wire \i2c_temp_word[6] ;
 wire \i2c_temp_word[7] ;
 wire \i2c_temp_word[8] ;
 wire \i2c_temp_word[9] ;
 wire \i2c_timeout[0] ;
 wire \i2c_timeout[1] ;
 wire \i2c_timeout[2] ;
 wire \i2c_timeout[3] ;
 wire \i2c_timeout[4] ;
 wire \i2c_timeout[5] ;
 wire \i2c_timeout[6] ;
 wire \i2c_timeout[7] ;
 wire \max_q[0] ;
 wire \max_q[10] ;
 wire \max_q[11] ;
 wire \max_q[12] ;
 wire \max_q[13] ;
 wire \max_q[14] ;
 wire \max_q[15] ;
 wire \max_q[1] ;
 wire \max_q[2] ;
 wire \max_q[3] ;
 wire \max_q[4] ;
 wire \max_q[5] ;
 wire \max_q[6] ;
 wire \max_q[7] ;
 wire \max_q[8] ;
 wire \max_q[9] ;
 wire \min_q[0] ;
 wire \min_q[10] ;
 wire \min_q[11] ;
 wire \min_q[12] ;
 wire \min_q[13] ;
 wire \min_q[14] ;
 wire \min_q[15] ;
 wire \min_q[1] ;
 wire \min_q[2] ;
 wire \min_q[3] ;
 wire \min_q[4] ;
 wire \min_q[5] ;
 wire \min_q[6] ;
 wire \min_q[7] ;
 wire \min_q[8] ;
 wire \min_q[9] ;
 wire \ms_cnt[0] ;
 wire \ms_cnt[10] ;
 wire \ms_cnt[11] ;
 wire \ms_cnt[12] ;
 wire \ms_cnt[13] ;
 wire \ms_cnt[14] ;
 wire \ms_cnt[15] ;
 wire \ms_cnt[16] ;
 wire \ms_cnt[17] ;
 wire \ms_cnt[18] ;
 wire \ms_cnt[19] ;
 wire \ms_cnt[1] ;
 wire \ms_cnt[20] ;
 wire \ms_cnt[21] ;
 wire \ms_cnt[22] ;
 wire \ms_cnt[23] ;
 wire \ms_cnt[24] ;
 wire \ms_cnt[25] ;
 wire \ms_cnt[26] ;
 wire \ms_cnt[27] ;
 wire \ms_cnt[28] ;
 wire \ms_cnt[29] ;
 wire \ms_cnt[2] ;
 wire \ms_cnt[30] ;
 wire \ms_cnt[31] ;
 wire \ms_cnt[3] ;
 wire \ms_cnt[4] ;
 wire \ms_cnt[5] ;
 wire \ms_cnt[6] ;
 wire \ms_cnt[7] ;
 wire \ms_cnt[8] ;
 wire \ms_cnt[9] ;
 wire \ms_div[0] ;
 wire \ms_div[10] ;
 wire \ms_div[11] ;
 wire \ms_div[12] ;
 wire \ms_div[13] ;
 wire \ms_div[14] ;
 wire \ms_div[15] ;
 wire \ms_div[1] ;
 wire \ms_div[2] ;
 wire \ms_div[3] ;
 wire \ms_div[4] ;
 wire \ms_div[5] ;
 wire \ms_div[6] ;
 wire \ms_div[7] ;
 wire \ms_div[8] ;
 wire \ms_div[9] ;
 wire \qstate[0] ;
 wire \qstate[2] ;
 wire \qstate[3] ;
 wire \qstate[4] ;
 wire \r_alarm_cfg[10] ;
 wire \r_alarm_cfg[11] ;
 wire \r_alarm_cfg[12] ;
 wire \r_alarm_cfg[13] ;
 wire \r_alarm_cfg[14] ;
 wire \r_alarm_cfg[15] ;
 wire \r_alarm_cfg[8] ;
 wire \r_alarm_cfg[9] ;
 wire \r_alarm_high_warn[0] ;
 wire \r_alarm_high_warn[10] ;
 wire \r_alarm_high_warn[11] ;
 wire \r_alarm_high_warn[12] ;
 wire \r_alarm_high_warn[13] ;
 wire \r_alarm_high_warn[14] ;
 wire \r_alarm_high_warn[15] ;
 wire \r_alarm_high_warn[1] ;
 wire \r_alarm_high_warn[2] ;
 wire \r_alarm_high_warn[3] ;
 wire \r_alarm_high_warn[4] ;
 wire \r_alarm_high_warn[5] ;
 wire \r_alarm_high_warn[6] ;
 wire \r_alarm_high_warn[7] ;
 wire \r_alarm_high_warn[8] ;
 wire \r_alarm_high_warn[9] ;
 wire \r_alarm_low_warn[0] ;
 wire \r_alarm_low_warn[10] ;
 wire \r_alarm_low_warn[11] ;
 wire \r_alarm_low_warn[12] ;
 wire \r_alarm_low_warn[13] ;
 wire \r_alarm_low_warn[14] ;
 wire \r_alarm_low_warn[15] ;
 wire \r_alarm_low_warn[1] ;
 wire \r_alarm_low_warn[2] ;
 wire \r_alarm_low_warn[3] ;
 wire \r_alarm_low_warn[4] ;
 wire \r_alarm_low_warn[5] ;
 wire \r_alarm_low_warn[6] ;
 wire \r_alarm_low_warn[7] ;
 wire \r_alarm_low_warn[8] ;
 wire \r_alarm_low_warn[9] ;
 wire \r_ctrl[0] ;
 wire \r_ctrl[3] ;
 wire \r_ctrl[4] ;
 wire \r_ctrl[5] ;
 wire \r_ctrl[9] ;
 wire \r_error_cnt[0] ;
 wire \r_error_cnt[10] ;
 wire \r_error_cnt[11] ;
 wire \r_error_cnt[12] ;
 wire \r_error_cnt[13] ;
 wire \r_error_cnt[14] ;
 wire \r_error_cnt[15] ;
 wire \r_error_cnt[16] ;
 wire \r_error_cnt[17] ;
 wire \r_error_cnt[18] ;
 wire \r_error_cnt[19] ;
 wire \r_error_cnt[1] ;
 wire \r_error_cnt[20] ;
 wire \r_error_cnt[21] ;
 wire \r_error_cnt[22] ;
 wire \r_error_cnt[23] ;
 wire \r_error_cnt[24] ;
 wire \r_error_cnt[25] ;
 wire \r_error_cnt[26] ;
 wire \r_error_cnt[27] ;
 wire \r_error_cnt[28] ;
 wire \r_error_cnt[29] ;
 wire \r_error_cnt[2] ;
 wire \r_error_cnt[30] ;
 wire \r_error_cnt[31] ;
 wire \r_error_cnt[3] ;
 wire \r_error_cnt[4] ;
 wire \r_error_cnt[5] ;
 wire \r_error_cnt[6] ;
 wire \r_error_cnt[7] ;
 wire \r_error_cnt[8] ;
 wire \r_error_cnt[9] ;
 wire \r_i2c_cfg[0] ;
 wire \r_i2c_cfg[16] ;
 wire \r_i2c_cfg[17] ;
 wire \r_i2c_cfg[18] ;
 wire \r_i2c_cfg[19] ;
 wire \r_i2c_cfg[1] ;
 wire \r_i2c_cfg[20] ;
 wire \r_i2c_cfg[21] ;
 wire \r_i2c_cfg[22] ;
 wire \r_i2c_cfg[23] ;
 wire \r_i2c_cfg[24] ;
 wire \r_i2c_cfg[25] ;
 wire \r_i2c_cfg[26] ;
 wire \r_i2c_cfg[27] ;
 wire \r_i2c_cfg[28] ;
 wire \r_i2c_cfg[29] ;
 wire \r_i2c_cfg[2] ;
 wire \r_i2c_cfg[30] ;
 wire \r_i2c_cfg[31] ;
 wire \r_i2c_cfg[3] ;
 wire \r_i2c_cfg[4] ;
 wire \r_i2c_cfg[5] ;
 wire \r_i2c_cfg[6] ;
 wire \r_sample_cnt[0] ;
 wire \r_sample_cnt[10] ;
 wire \r_sample_cnt[11] ;
 wire \r_sample_cnt[12] ;
 wire \r_sample_cnt[13] ;
 wire \r_sample_cnt[14] ;
 wire \r_sample_cnt[15] ;
 wire \r_sample_cnt[16] ;
 wire \r_sample_cnt[17] ;
 wire \r_sample_cnt[18] ;
 wire \r_sample_cnt[19] ;
 wire \r_sample_cnt[1] ;
 wire \r_sample_cnt[20] ;
 wire \r_sample_cnt[21] ;
 wire \r_sample_cnt[22] ;
 wire \r_sample_cnt[23] ;
 wire \r_sample_cnt[24] ;
 wire \r_sample_cnt[25] ;
 wire \r_sample_cnt[26] ;
 wire \r_sample_cnt[27] ;
 wire \r_sample_cnt[28] ;
 wire \r_sample_cnt[29] ;
 wire \r_sample_cnt[2] ;
 wire \r_sample_cnt[30] ;
 wire \r_sample_cnt[31] ;
 wire \r_sample_cnt[3] ;
 wire \r_sample_cnt[4] ;
 wire \r_sample_cnt[5] ;
 wire \r_sample_cnt[6] ;
 wire \r_sample_cnt[7] ;
 wire \r_sample_cnt[8] ;
 wire \r_sample_cnt[9] ;
 wire \r_sample_period[0] ;
 wire \r_sample_period[10] ;
 wire \r_sample_period[11] ;
 wire \r_sample_period[12] ;
 wire \r_sample_period[13] ;
 wire \r_sample_period[14] ;
 wire \r_sample_period[15] ;
 wire \r_sample_period[16] ;
 wire \r_sample_period[17] ;
 wire \r_sample_period[18] ;
 wire \r_sample_period[19] ;
 wire \r_sample_period[1] ;
 wire \r_sample_period[20] ;
 wire \r_sample_period[21] ;
 wire \r_sample_period[22] ;
 wire \r_sample_period[23] ;
 wire \r_sample_period[24] ;
 wire \r_sample_period[25] ;
 wire \r_sample_period[26] ;
 wire \r_sample_period[27] ;
 wire \r_sample_period[28] ;
 wire \r_sample_period[29] ;
 wire \r_sample_period[2] ;
 wire \r_sample_period[30] ;
 wire \r_sample_period[31] ;
 wire \r_sample_period[3] ;
 wire \r_sample_period[4] ;
 wire \r_sample_period[5] ;
 wire \r_sample_period[6] ;
 wire \r_sample_period[7] ;
 wire \r_sample_period[8] ;
 wire \r_sample_period[9] ;
 wire \r_scratch[0] ;
 wire \r_scratch[10] ;
 wire \r_scratch[11] ;
 wire \r_scratch[12] ;
 wire \r_scratch[13] ;
 wire \r_scratch[14] ;
 wire \r_scratch[15] ;
 wire \r_scratch[16] ;
 wire \r_scratch[17] ;
 wire \r_scratch[18] ;
 wire \r_scratch[19] ;
 wire \r_scratch[1] ;
 wire \r_scratch[20] ;
 wire \r_scratch[21] ;
 wire \r_scratch[22] ;
 wire \r_scratch[23] ;
 wire \r_scratch[24] ;
 wire \r_scratch[25] ;
 wire \r_scratch[26] ;
 wire \r_scratch[27] ;
 wire \r_scratch[28] ;
 wire \r_scratch[29] ;
 wire \r_scratch[2] ;
 wire \r_scratch[30] ;
 wire \r_scratch[31] ;
 wire \r_scratch[3] ;
 wire \r_scratch[4] ;
 wire \r_scratch[5] ;
 wire \r_scratch[6] ;
 wire \r_scratch[7] ;
 wire \r_scratch[8] ;
 wire \r_scratch[9] ;
 wire \r_temp_filtered[0] ;
 wire \r_temp_filtered[10] ;
 wire \r_temp_filtered[11] ;
 wire \r_temp_filtered[12] ;
 wire \r_temp_filtered[13] ;
 wire \r_temp_filtered[14] ;
 wire \r_temp_filtered[15] ;
 wire \r_temp_filtered[1] ;
 wire \r_temp_filtered[2] ;
 wire \r_temp_filtered[3] ;
 wire \r_temp_filtered[4] ;
 wire \r_temp_filtered[5] ;
 wire \r_temp_filtered[6] ;
 wire \r_temp_filtered[7] ;
 wire \r_temp_filtered[8] ;
 wire \r_temp_filtered[9] ;
 wire \r_temp_max[0] ;
 wire \r_temp_max[10] ;
 wire \r_temp_max[11] ;
 wire \r_temp_max[12] ;
 wire \r_temp_max[13] ;
 wire \r_temp_max[14] ;
 wire \r_temp_max[15] ;
 wire \r_temp_max[1] ;
 wire \r_temp_max[2] ;
 wire \r_temp_max[3] ;
 wire \r_temp_max[4] ;
 wire \r_temp_max[5] ;
 wire \r_temp_max[6] ;
 wire \r_temp_max[7] ;
 wire \r_temp_max[8] ;
 wire \r_temp_max[9] ;
 wire \r_temp_min[0] ;
 wire \r_temp_min[10] ;
 wire \r_temp_min[11] ;
 wire \r_temp_min[12] ;
 wire \r_temp_min[13] ;
 wire \r_temp_min[14] ;
 wire \r_temp_min[15] ;
 wire \r_temp_min[1] ;
 wire \r_temp_min[2] ;
 wire \r_temp_min[3] ;
 wire \r_temp_min[4] ;
 wire \r_temp_min[5] ;
 wire \r_temp_min[6] ;
 wire \r_temp_min[7] ;
 wire \r_temp_min[8] ;
 wire \r_temp_min[9] ;
 wire \r_temp_raw[10] ;
 wire \r_temp_raw[11] ;
 wire \r_temp_raw[12] ;
 wire \r_temp_raw[13] ;
 wire \r_temp_raw[14] ;
 wire \r_temp_raw[15] ;
 wire \r_temp_raw[4] ;
 wire \r_temp_raw[5] ;
 wire \r_temp_raw[6] ;
 wire \r_temp_raw[7] ;
 wire \r_temp_raw[8] ;
 wire \r_temp_raw[9] ;
 wire \rd_addr[2] ;
 wire \rd_addr[3] ;
 wire \rd_addr[4] ;
 wire \rd_addr[5] ;
 wire \rd_addr[6] ;
 wire \rd_addr[7] ;
 wire \rd_addr[8] ;
 wire rd_req;
 wire \resp_idx[0] ;
 wire \resp_idx[1] ;
 wire \resp_idx[2] ;
 wire \resp_st[0] ;
 wire \resp_st[1] ;
 wire \resp_st[2] ;
 wire \resp_st[3] ;
 wire \resp_val[0] ;
 wire \resp_val[10] ;
 wire \resp_val[11] ;
 wire \resp_val[12] ;
 wire \resp_val[13] ;
 wire \resp_val[14] ;
 wire \resp_val[15] ;
 wire \resp_val[16] ;
 wire \resp_val[17] ;
 wire \resp_val[18] ;
 wire \resp_val[19] ;
 wire \resp_val[1] ;
 wire \resp_val[20] ;
 wire \resp_val[21] ;
 wire \resp_val[22] ;
 wire \resp_val[23] ;
 wire \resp_val[24] ;
 wire \resp_val[25] ;
 wire \resp_val[26] ;
 wire \resp_val[27] ;
 wire \resp_val[28] ;
 wire \resp_val[29] ;
 wire \resp_val[2] ;
 wire \resp_val[30] ;
 wire \resp_val[31] ;
 wire \resp_val[3] ;
 wire \resp_val[4] ;
 wire \resp_val[5] ;
 wire \resp_val[6] ;
 wire \resp_val[7] ;
 wire \resp_val[8] ;
 wire \resp_val[9] ;
 wire net1;
 wire net2;
 wire \rx_data[0] ;
 wire \rx_data[1] ;
 wire \rx_data[2] ;
 wire rx_valid;
 wire net6;
 wire net3;
 wire net7;
 wire net8;
 wire tx_busy;
 wire \tx_data[0] ;
 wire \tx_data[1] ;
 wire \tx_data[2] ;
 wire \tx_data[3] ;
 wire \tx_data[4] ;
 wire \tx_data[5] ;
 wire \tx_data[6] ;
 wire \tx_data[7] ;
 wire tx_start;
 wire \u_alarm.cnt_hi[0] ;
 wire \u_alarm.cnt_hi[1] ;
 wire \u_alarm.cnt_hi[2] ;
 wire \u_alarm.cnt_hi[3] ;
 wire \u_alarm.cnt_hi[4] ;
 wire \u_alarm.cnt_hi[5] ;
 wire \u_alarm.cnt_hi[6] ;
 wire \u_alarm.cnt_hi[7] ;
 wire \u_alarm.cnt_lo[0] ;
 wire \u_alarm.cnt_lo[1] ;
 wire \u_alarm.cnt_lo[2] ;
 wire \u_alarm.cnt_lo[3] ;
 wire \u_alarm.cnt_lo[4] ;
 wire \u_alarm.cnt_lo[5] ;
 wire \u_alarm.cnt_lo[6] ;
 wire \u_alarm.cnt_lo[7] ;
 wire \u_ema.acc[0] ;
 wire \u_ema.acc[1] ;
 wire \u_ema.acc[2] ;
 wire \u_ema.x[14] ;
 wire \u_ema.x[15] ;
 wire \u_i2c.ack_bit ;
 wire \u_i2c.attempt[0] ;
 wire \u_i2c.attempt[1] ;
 wire \u_i2c.attempt[2] ;
 wire \u_i2c.attempt[3] ;
 wire \u_i2c.attempt[4] ;
 wire \u_i2c.attempt[5] ;
 wire \u_i2c.attempt[6] ;
 wire \u_i2c.attempt[7] ;
 wire \u_i2c.bit_idx[0] ;
 wire \u_i2c.bit_idx[1] ;
 wire \u_i2c.bit_idx[2] ;
 wire \u_i2c.bit_idx[3] ;
 wire \u_i2c.byte_step[0] ;
 wire \u_i2c.byte_step[2] ;
 wire \u_i2c.byte_step[3] ;
 wire \u_i2c.byte_step[4] ;
 wire \u_i2c.err_nack_r ;
 wire \u_i2c.err_timeout_r ;
 wire \u_i2c.rx_bit ;
 wire \u_i2c.rx_byte[1] ;
 wire \u_i2c.rx_byte[2] ;
 wire \u_i2c.rx_byte[3] ;
 wire \u_i2c.rx_byte[4] ;
 wire \u_i2c.rx_byte[5] ;
 wire \u_i2c.rx_byte[6] ;
 wire \u_i2c.rx_byte[7] ;
 wire \u_i2c.shreg[7] ;
 wire \u_i2c.state[0] ;
 wire \u_i2c.state[1] ;
 wire \u_i2c.state[2] ;
 wire \u_i2c.state[3] ;
 wire \u_i2c.t[0] ;
 wire \u_i2c.t[10] ;
 wire \u_i2c.t[11] ;
 wire \u_i2c.t[12] ;
 wire \u_i2c.t[13] ;
 wire \u_i2c.t[14] ;
 wire \u_i2c.t[15] ;
 wire \u_i2c.t[1] ;
 wire \u_i2c.t[2] ;
 wire \u_i2c.t[3] ;
 wire \u_i2c.t[4] ;
 wire \u_i2c.t[5] ;
 wire \u_i2c.t[6] ;
 wire \u_i2c.t[7] ;
 wire \u_i2c.t[8] ;
 wire \u_i2c.t[9] ;
 wire \u_i2c.temp_hi[0] ;
 wire \u_i2c.temp_hi[1] ;
 wire \u_i2c.temp_hi[2] ;
 wire \u_i2c.temp_hi[3] ;
 wire \u_i2c.temp_hi[4] ;
 wire \u_i2c.temp_hi[5] ;
 wire \u_i2c.temp_hi[6] ;
 wire \u_i2c.temp_hi[7] ;
 wire \u_i2c.temp_lo[4] ;
 wire \u_i2c.temp_lo[5] ;
 wire \u_i2c.temp_lo[6] ;
 wire \u_i2c.temp_lo[7] ;
 wire \u_i2c.wd[0] ;
 wire \u_i2c.wd[10] ;
 wire \u_i2c.wd[11] ;
 wire \u_i2c.wd[12] ;
 wire \u_i2c.wd[13] ;
 wire \u_i2c.wd[14] ;
 wire \u_i2c.wd[15] ;
 wire \u_i2c.wd[1] ;
 wire \u_i2c.wd[2] ;
 wire \u_i2c.wd[3] ;
 wire \u_i2c.wd[4] ;
 wire \u_i2c.wd[5] ;
 wire \u_i2c.wd[6] ;
 wire \u_i2c.wd[7] ;
 wire \u_i2c.wd[8] ;
 wire \u_i2c.wd[9] ;
 wire \u_rx.bitidx[0] ;
 wire \u_rx.bitidx[1] ;
 wire \u_rx.bitidx[2] ;
 wire \u_rx.bitidx[3] ;
 wire \u_rx.cnt[0] ;
 wire \u_rx.cnt[10] ;
 wire \u_rx.cnt[11] ;
 wire \u_rx.cnt[12] ;
 wire \u_rx.cnt[13] ;
 wire \u_rx.cnt[14] ;
 wire \u_rx.cnt[15] ;
 wire \u_rx.cnt[1] ;
 wire \u_rx.cnt[2] ;
 wire \u_rx.cnt[3] ;
 wire \u_rx.cnt[4] ;
 wire \u_rx.cnt[5] ;
 wire \u_rx.cnt[6] ;
 wire \u_rx.cnt[7] ;
 wire \u_rx.cnt[8] ;
 wire \u_rx.cnt[9] ;
 wire \u_rx.data[3] ;
 wire \u_rx.data[4] ;
 wire \u_rx.data[5] ;
 wire \u_rx.data[6] ;
 wire \u_rx.data[7] ;
 wire \u_rx.rx_prev ;
 wire \u_rx.rx_sync ;
 wire \u_rx.shreg[0] ;
 wire \u_rx.shreg[1] ;
 wire \u_rx.shreg[2] ;
 wire \u_rx.shreg[3] ;
 wire \u_rx.shreg[4] ;
 wire \u_rx.shreg[5] ;
 wire \u_rx.shreg[6] ;
 wire \u_rx.shreg[7] ;
 wire \u_rx.state[0] ;
 wire \u_rx.state[1] ;
 wire \u_rx.state[2] ;
 wire \u_rx.state[3] ;
 wire \u_tx.bitidx[0] ;
 wire \u_tx.bitidx[1] ;
 wire \u_tx.bitidx[2] ;
 wire \u_tx.bitidx[3] ;
 wire \u_tx.cnt[0] ;
 wire \u_tx.cnt[10] ;
 wire \u_tx.cnt[11] ;
 wire \u_tx.cnt[12] ;
 wire \u_tx.cnt[13] ;
 wire \u_tx.cnt[14] ;
 wire \u_tx.cnt[15] ;
 wire \u_tx.cnt[1] ;
 wire \u_tx.cnt[2] ;
 wire \u_tx.cnt[3] ;
 wire \u_tx.cnt[4] ;
 wire \u_tx.cnt[5] ;
 wire \u_tx.cnt[6] ;
 wire \u_tx.cnt[7] ;
 wire \u_tx.cnt[8] ;
 wire \u_tx.cnt[9] ;
 wire \u_tx.shreg[0] ;
 wire \u_tx.shreg[1] ;
 wire \u_tx.shreg[2] ;
 wire \u_tx.shreg[3] ;
 wire \u_tx.shreg[4] ;
 wire \u_tx.shreg[5] ;
 wire \u_tx.shreg[6] ;
 wire \u_tx.shreg[7] ;
 wire \u_tx.shreg[8] ;
 wire \u_tx.state[0] ;
 wire \wr_addr[2] ;
 wire \wr_addr[3] ;
 wire \wr_addr[4] ;
 wire \wr_addr[5] ;
 wire \wr_addr[6] ;
 wire \wr_addr[7] ;
 wire \wr_addr[8] ;
 wire \wr_data[0] ;
 wire \wr_data[10] ;
 wire \wr_data[11] ;
 wire \wr_data[12] ;
 wire \wr_data[13] ;
 wire \wr_data[14] ;
 wire \wr_data[15] ;
 wire \wr_data[16] ;
 wire \wr_data[17] ;
 wire \wr_data[18] ;
 wire \wr_data[19] ;
 wire \wr_data[1] ;
 wire \wr_data[20] ;
 wire \wr_data[21] ;
 wire \wr_data[22] ;
 wire \wr_data[23] ;
 wire \wr_data[24] ;
 wire \wr_data[25] ;
 wire \wr_data[26] ;
 wire \wr_data[27] ;
 wire \wr_data[28] ;
 wire \wr_data[29] ;
 wire \wr_data[2] ;
 wire \wr_data[30] ;
 wire \wr_data[31] ;
 wire \wr_data[3] ;
 wire \wr_data[4] ;
 wire \wr_data[5] ;
 wire \wr_data[6] ;
 wire \wr_data[7] ;
 wire \wr_data[8] ;
 wire \wr_data[9] ;
 wire wr_en;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net38;
 wire net39;
 wire net40;
 wire net41;
 wire net42;
 wire net43;
 wire net44;
 wire net45;
 wire net46;
 wire net47;
 wire net48;
 wire net49;
 wire net50;
 wire net51;
 wire net52;
 wire net53;
 wire net54;
 wire net55;
 wire net56;
 wire net57;
 wire net58;
 wire net59;
 wire net60;
 wire net61;
 wire net62;
 wire net63;
 wire net64;
 wire net65;
 wire net66;
 wire net67;
 wire net68;
 wire net69;
 wire net70;
 wire net71;
 wire net72;
 wire net73;
 wire net74;
 wire net75;
 wire net76;
 wire net77;
 wire net78;
 wire net79;
 wire net80;
 wire net81;
 wire net82;
 wire net83;
 wire net84;
 wire net85;
 wire net86;
 wire net87;
 wire net88;
 wire net89;
 wire net90;
 wire net91;
 wire net92;
 wire net93;
 wire net94;
 wire net95;
 wire net96;
 wire net97;
 wire net98;
 wire net99;
 wire net100;
 wire net101;
 wire net102;
 wire net103;
 wire net104;
 wire net105;
 wire net106;
 wire net107;
 wire net108;
 wire net109;
 wire net110;
 wire net111;
 wire net112;
 wire net113;
 wire net114;
 wire net115;
 wire net116;
 wire net117;
 wire net118;
 wire net119;
 wire net120;
 wire net121;
 wire net122;
 wire net123;
 wire net124;
 wire net125;
 wire net126;
 wire net127;
 wire net128;
 wire net129;
 wire net130;
 wire net131;
 wire net132;
 wire net133;
 wire net134;
 wire net135;
 wire net136;
 wire net137;
 wire net138;
 wire net139;
 wire net140;
 wire net141;
 wire net142;
 wire net143;
 wire net144;
 wire net145;
 wire net146;
 wire net147;
 wire net148;
 wire net149;
 wire net150;
 wire net151;
 wire net152;
 wire net153;
 wire net154;
 wire net155;
 wire net156;
 wire net157;
 wire net158;
 wire net159;
 wire net160;
 wire net161;
 wire net162;
 wire net163;
 wire net164;
 wire net165;
 wire net166;
 wire net167;
 wire net168;
 wire net169;
 wire net170;
 wire net171;
 wire net172;
 wire net173;
 wire net174;
 wire net175;
 wire net176;
 wire net177;
 wire net178;
 wire net179;
 wire net180;
 wire net181;
 wire net182;
 wire net183;
 wire net184;
 wire net185;
 wire net186;
 wire net187;
 wire net188;
 wire net189;
 wire net190;
 wire net191;
 wire net192;
 wire net193;
 wire net194;
 wire net195;
 wire net196;
 wire net197;
 wire net198;
 wire net199;
 wire net200;
 wire net201;
 wire net202;
 wire net203;
 wire net204;
 wire net205;
 wire net206;
 wire net207;
 wire net208;
 wire net209;
 wire net210;
 wire net211;
 wire net212;
 wire net213;
 wire net214;
 wire net215;
 wire net216;
 wire net217;
 wire net218;
 wire net219;
 wire net220;
 wire net221;
 wire net222;
 wire net223;
 wire net224;
 wire net225;
 wire net226;
 wire net227;
 wire net228;
 wire net229;
 wire net230;
 wire net231;
 wire net232;
 wire net233;
 wire net234;
 wire net235;
 wire net236;
 wire net237;
 wire net238;
 wire net239;
 wire net240;
 wire net241;
 wire net242;
 wire net243;
 wire net244;
 wire net245;
 wire net246;
 wire net247;
 wire net248;
 wire net249;
 wire net250;
 wire net251;
 wire net252;
 wire net253;
 wire net254;
 wire net255;
 wire net256;
 wire net257;
 wire net258;
 wire net259;
 wire net260;
 wire net261;
 wire net262;
 wire net263;
 wire net264;
 wire net265;
 wire net266;
 wire net267;
 wire net268;
 wire net269;
 wire net270;
 wire net271;
 wire net272;
 wire net273;
 wire net274;
 wire net275;
 wire net276;
 wire net277;
 wire net278;
 wire net279;
 wire net280;
 wire net281;
 wire net282;
 wire net283;
 wire net284;
 wire net285;
 wire net286;
 wire net287;
 wire net288;
 wire net289;
 wire net290;
 wire net291;
 wire net292;
 wire net293;
 wire net294;
 wire net295;
 wire net296;
 wire net297;
 wire net298;
 wire net299;
 wire net300;
 wire net301;
 wire net302;
 wire net303;
 wire net304;
 wire net305;
 wire net306;
 wire net307;
 wire net308;
 wire net309;
 wire net310;
 wire net311;
 wire net312;
 wire net313;
 wire net314;
 wire net315;
 wire net316;
 wire net317;
 wire net318;
 wire net319;
 wire net320;
 wire net321;
 wire net322;
 wire net323;
 wire net324;
 wire net325;
 wire net326;
 wire net327;
 wire net328;
 wire net329;
 wire net330;
 wire net331;
 wire net332;
 wire net333;
 wire net334;
 wire net335;
 wire net336;
 wire net337;
 wire net338;
 wire net339;
 wire net340;
 wire net341;
 wire net342;
 wire net343;
 wire net344;
 wire net345;
 wire net346;
 wire net347;
 wire net348;
 wire net349;
 wire net350;
 wire net351;
 wire net352;
 wire net353;
 wire net354;
 wire net355;
 wire net356;
 wire net357;
 wire clknet_leaf_0_clk;
 wire clknet_leaf_1_clk;
 wire clknet_leaf_2_clk;
 wire clknet_leaf_3_clk;
 wire clknet_leaf_4_clk;
 wire clknet_leaf_5_clk;
 wire clknet_leaf_6_clk;
 wire clknet_leaf_7_clk;
 wire clknet_leaf_8_clk;
 wire clknet_leaf_9_clk;
 wire clknet_leaf_10_clk;
 wire clknet_leaf_11_clk;
 wire clknet_leaf_12_clk;
 wire clknet_leaf_13_clk;
 wire clknet_leaf_14_clk;
 wire clknet_leaf_15_clk;
 wire clknet_leaf_16_clk;
 wire clknet_leaf_17_clk;
 wire clknet_leaf_18_clk;
 wire clknet_leaf_19_clk;
 wire clknet_leaf_20_clk;
 wire clknet_leaf_21_clk;
 wire clknet_leaf_22_clk;
 wire clknet_leaf_23_clk;
 wire clknet_leaf_24_clk;
 wire clknet_leaf_25_clk;
 wire clknet_leaf_26_clk;
 wire clknet_leaf_27_clk;
 wire clknet_leaf_28_clk;
 wire clknet_leaf_29_clk;
 wire clknet_leaf_30_clk;
 wire clknet_leaf_31_clk;
 wire clknet_leaf_32_clk;
 wire clknet_leaf_33_clk;
 wire clknet_leaf_34_clk;
 wire clknet_leaf_35_clk;
 wire clknet_leaf_36_clk;
 wire clknet_leaf_37_clk;
 wire clknet_leaf_38_clk;
 wire clknet_leaf_39_clk;
 wire clknet_leaf_40_clk;
 wire clknet_leaf_41_clk;
 wire clknet_leaf_42_clk;
 wire clknet_leaf_43_clk;
 wire clknet_leaf_44_clk;
 wire clknet_leaf_45_clk;
 wire clknet_leaf_46_clk;
 wire clknet_leaf_47_clk;
 wire clknet_leaf_48_clk;
 wire clknet_leaf_49_clk;
 wire clknet_leaf_50_clk;
 wire clknet_leaf_51_clk;
 wire clknet_leaf_52_clk;
 wire clknet_leaf_53_clk;
 wire clknet_leaf_54_clk;
 wire clknet_leaf_55_clk;
 wire clknet_leaf_56_clk;
 wire clknet_leaf_57_clk;
 wire clknet_leaf_58_clk;
 wire clknet_leaf_59_clk;
 wire clknet_leaf_60_clk;
 wire clknet_leaf_61_clk;
 wire clknet_leaf_62_clk;
 wire clknet_leaf_63_clk;
 wire clknet_leaf_64_clk;
 wire clknet_leaf_65_clk;
 wire clknet_leaf_66_clk;
 wire clknet_leaf_67_clk;
 wire clknet_leaf_68_clk;
 wire clknet_leaf_69_clk;
 wire clknet_leaf_70_clk;
 wire clknet_leaf_71_clk;
 wire clknet_leaf_72_clk;
 wire clknet_leaf_73_clk;
 wire clknet_leaf_74_clk;
 wire clknet_leaf_75_clk;
 wire clknet_leaf_76_clk;
 wire clknet_leaf_77_clk;
 wire clknet_leaf_78_clk;
 wire clknet_leaf_79_clk;
 wire clknet_0_clk;
 wire clknet_4_0_0_clk;
 wire clknet_4_1_0_clk;
 wire clknet_4_2_0_clk;
 wire clknet_4_3_0_clk;
 wire clknet_4_4_0_clk;
 wire clknet_4_5_0_clk;
 wire clknet_4_6_0_clk;
 wire clknet_4_7_0_clk;
 wire clknet_4_8_0_clk;
 wire clknet_4_9_0_clk;
 wire clknet_4_10_0_clk;
 wire clknet_4_11_0_clk;
 wire clknet_4_12_0_clk;
 wire clknet_4_13_0_clk;
 wire clknet_4_14_0_clk;
 wire clknet_4_15_0_clk;
 wire net358;
 wire net359;
 wire net360;
 wire net361;
 wire net362;
 wire net363;
 wire net364;
 wire net365;
 wire net366;
 wire net367;
 wire net368;
 wire net369;
 wire net370;
 wire net371;
 wire net372;
 wire net373;
 wire net374;
 wire net375;
 wire net376;
 wire net377;
 wire net378;
 wire net379;
 wire net380;
 wire net381;
 wire net382;
 wire net383;
 wire net384;
 wire net385;
 wire net386;
 wire net387;
 wire net388;
 wire net389;
 wire net390;
 wire net391;
 wire net392;
 wire net393;
 wire net394;
 wire net395;
 wire net396;
 wire net397;
 wire net398;
 wire net399;
 wire net400;
 wire net401;
 wire net402;
 wire net403;
 wire net404;
 wire net405;
 wire net406;
 wire net407;
 wire net408;
 wire net409;
 wire net410;
 wire net411;
 wire net412;
 wire net413;
 wire net414;
 wire net415;
 wire net416;
 wire net417;
 wire net418;
 wire net419;
 wire net420;
 wire net421;
 wire net422;
 wire net423;
 wire net424;
 wire net425;
 wire net426;
 wire net427;
 wire net428;
 wire net429;
 wire net430;
 wire net431;
 wire net432;
 wire net433;
 wire net434;
 wire net435;
 wire net436;
 wire net437;
 wire net438;
 wire net439;
 wire net440;
 wire net441;
 wire net442;
 wire net443;
 wire net444;
 wire net445;
 wire net446;
 wire net447;
 wire net448;
 wire net449;
 wire net450;
 wire net451;
 wire net452;
 wire net453;
 wire net454;
 wire net455;
 wire net456;
 wire net457;
 wire net458;
 wire net459;
 wire net460;
 wire net461;
 wire net462;
 wire net463;
 wire net464;
 wire net465;
 wire net466;
 wire net467;
 wire net468;
 wire net469;
 wire net470;
 wire net471;
 wire net472;
 wire net473;
 wire net474;
 wire net475;
 wire net476;
 wire net477;
 wire net478;
 wire net479;
 wire net480;
 wire net481;
 wire net482;
 wire net483;
 wire net484;
 wire net485;
 wire net486;
 wire net487;
 wire net488;
 wire net489;
 wire net490;
 wire net491;
 wire net492;
 wire net493;
 wire net494;
 wire net495;
 wire net496;
 wire net497;
 wire net498;
 wire net499;
 wire net500;
 wire net501;
 wire net502;
 wire net503;
 wire net504;
 wire net505;
 wire net506;
 wire net507;
 wire net508;
 wire net509;
 wire net510;
 wire net511;
 wire net512;
 wire net513;
 wire net514;
 wire net515;
 wire net516;
 wire net517;
 wire net518;
 wire net519;
 wire net520;
 wire net521;
 wire net522;
 wire net523;
 wire net524;
 wire net525;
 wire net526;
 wire net527;
 wire net528;
 wire net529;
 wire net530;
 wire net531;
 wire net532;
 wire net533;
 wire net534;
 wire net535;
 wire net536;
 wire net537;
 wire net538;
 wire net539;
 wire net540;
 wire net541;
 wire net542;
 wire net543;
 wire net544;
 wire net545;
 wire net546;
 wire net547;
 wire net548;
 wire net549;
 wire net550;
 wire net551;
 wire net552;
 wire net553;
 wire net554;
 wire net555;
 wire net556;
 wire net557;
 wire net558;
 wire net559;
 wire net560;
 wire net561;
 wire net562;
 wire net563;
 wire net564;
 wire net565;
 wire net566;
 wire net567;
 wire net568;
 wire net569;
 wire net570;
 wire net571;
 wire net572;
 wire net573;
 wire net574;
 wire net575;
 wire net576;
 wire net577;
 wire net578;
 wire net579;
 wire net580;
 wire net581;
 wire net582;
 wire net583;
 wire net584;
 wire net585;
 wire net586;
 wire net587;
 wire net588;
 wire net589;
 wire net590;
 wire net591;
 wire net592;
 wire net593;
 wire net594;
 wire net595;
 wire net596;
 wire net597;
 wire net598;
 wire net599;
 wire net600;
 wire net601;
 wire net602;
 wire net603;
 wire net604;
 wire net605;
 wire net606;
 wire net607;
 wire net608;
 wire net609;
 wire net610;
 wire net611;
 wire net612;
 wire net613;
 wire net614;
 wire net615;
 wire net616;
 wire net617;
 wire net618;
 wire net619;
 wire net620;
 wire net621;
 wire net622;
 wire net623;
 wire net624;
 wire net625;
 wire net626;
 wire net627;
 wire net628;
 wire net629;
 wire net630;
 wire net631;
 wire net632;
 wire net633;
 wire net634;
 wire net635;
 wire net636;
 wire net637;
 wire net638;
 wire net639;
 wire net640;
 wire net641;
 wire net642;
 wire net643;
 wire net644;
 wire net645;
 wire net646;
 wire net647;
 wire net648;
 wire net649;
 wire net650;
 wire net651;
 wire net652;
 wire net653;
 wire net654;
 wire net655;
 wire net656;
 wire net657;
 wire net658;
 wire net659;
 wire net660;
 wire net661;
 wire net662;
 wire net663;
 wire net664;
 wire net665;
 wire net666;
 wire net667;
 wire net668;
 wire net669;
 wire net670;
 wire net671;
 wire net672;
 wire net673;
 wire net674;
 wire net675;
 wire net676;
 wire net677;
 wire net678;
 wire net679;
 wire net680;
 wire net681;
 wire net682;
 wire net683;
 wire net684;
 wire net685;
 wire net686;
 wire net687;
 wire net688;
 wire net689;
 wire net690;
 wire net691;
 wire net692;
 wire net693;
 wire net694;
 wire net695;
 wire net696;
 wire net697;
 wire net698;
 wire net699;
 wire net700;
 wire net701;
 wire net702;
 wire net703;
 wire net704;
 wire net705;
 wire net706;
 wire net707;
 wire net708;
 wire net709;
 wire net710;
 wire net711;
 wire net712;
 wire net713;
 wire net714;
 wire net715;
 wire net716;
 wire net717;
 wire net718;
 wire net719;
 wire net720;
 wire net721;
 wire net722;
 wire net723;
 wire net724;
 wire net725;
 wire net726;
 wire net727;
 wire net728;
 wire net729;
 wire net730;
 wire net731;
 wire net732;
 wire net733;
 wire net734;
 wire net735;
 wire net736;
 wire net737;
 wire net738;
 wire net739;
 wire net740;
 wire net741;
 wire net742;
 wire net743;
 wire net744;
 wire net745;
 wire net746;
 wire net747;
 wire net748;
 wire net749;
 wire net750;
 wire net751;
 wire net752;
 wire net753;
 wire net754;
 wire net755;
 wire net756;
 wire net757;
 wire net758;
 wire net759;
 wire net760;
 wire net761;
 wire net762;
 wire net763;
 wire net764;
 wire net765;
 wire net766;
 wire net767;
 wire net768;
 wire net769;
 wire net770;
 wire net771;
 wire net772;
 wire net773;
 wire net774;
 wire net775;
 wire net776;
 wire net777;
 wire net778;
 wire net779;
 wire net780;
 wire net781;
 wire net782;
 wire net783;
 wire net784;
 wire net785;
 wire net786;
 wire net787;
 wire net788;
 wire net789;
 wire net790;
 wire net791;
 wire net792;
 wire net793;
 wire net794;
 wire net795;
 wire net796;
 wire net797;
 wire net798;
 wire net799;
 wire net800;
 wire net801;
 wire net802;
 wire net803;
 wire net804;
 wire net805;
 wire net806;
 wire net807;
 wire net808;
 wire net809;
 wire net810;
 wire net811;
 wire net812;
 wire net813;
 wire net814;
 wire net815;
 wire net816;
 wire net817;
 wire net818;
 wire net819;
 wire net820;
 wire net821;
 wire net822;
 wire net823;
 wire net824;
 wire net825;
 wire net826;
 wire net827;
 wire net828;
 wire net829;
 wire net830;
 wire net831;
 wire net832;
 wire net833;
 wire net834;
 wire net835;
 wire net836;
 wire net837;
 wire net838;
 wire net839;
 wire net840;
 wire net841;
 wire net842;
 wire net843;
 wire net844;
 wire net845;
 wire net846;
 wire net847;
 wire net848;
 wire net849;
 wire net850;
 wire net851;
 wire net852;
 wire net853;
 wire net854;
 wire net855;
 wire net856;
 wire net857;
 wire net858;
 wire net859;
 wire net860;
 wire net861;
 wire net862;
 wire net863;
 wire net864;
 wire net865;
 wire net866;
 wire net867;
 wire net868;
 wire net869;
 wire net870;
 wire net871;
 wire net872;
 wire net873;
 wire net874;
 wire net875;
 wire net876;
 wire net877;
 wire net878;
 wire net879;
 wire net880;
 wire net881;
 wire net882;
 wire net883;
 wire net884;
 wire net885;
 wire net886;
 wire net887;
 wire net888;
 wire net889;
 wire net890;
 wire net891;
 wire net892;
 wire net893;
 wire net894;
 wire net895;
 wire net896;
 wire net897;
 wire net898;
 wire net899;
 wire net900;
 wire net901;
 wire net902;
 wire net903;
 wire net904;
 wire net905;
 wire net906;
 wire net907;
 wire net908;
 wire net909;
 wire net910;
 wire net911;
 wire net912;
 wire net913;
 wire net914;
 wire net915;
 wire net916;
 wire net917;
 wire net918;
 wire net919;
 wire net920;
 wire net921;
 wire net922;
 wire net923;
 wire net924;
 wire net925;
 wire net926;
 wire net927;
 wire net928;
 wire net929;
 wire net930;
 wire net931;
 wire net932;
 wire net933;
 wire net934;
 wire net935;
 wire net936;
 wire net937;
 wire net938;
 wire net939;
 wire net940;
 wire net941;
 wire net942;
 wire net943;
 wire net944;
 wire net945;
 wire net946;
 wire net947;
 wire net948;
 wire net949;
 wire net950;
 wire net951;
 wire net952;
 wire net953;
 wire net954;
 wire net955;
 wire net956;
 wire net957;
 wire net958;
 wire net959;
 wire net960;
 wire net961;
 wire net962;
 wire net963;
 wire net964;
 wire net965;
 wire net966;
 wire net967;
 wire net968;
 wire net969;
 wire net970;
 wire net971;
 wire net972;
 wire net973;
 wire net974;
 wire net975;
 wire net976;
 wire net977;
 wire net978;
 wire net979;

 sky130_fd_sc_hd__diode_2 ANTENNA_1 (.DIODE(_0909_));
 sky130_fd_sc_hd__diode_2 ANTENNA_10 (.DIODE(\i2c_temp_word[11] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_11 (.DIODE(\r_sample_period[15] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_2 (.DIODE(\i2c_temp_word[11] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_3 (.DIODE(\i2c_temp_word[9] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_4 (.DIODE(\r_sample_period[15] ));
 sky130_fd_sc_hd__diode_2 ANTENNA_5 (.DIODE(net357));
 sky130_fd_sc_hd__diode_2 ANTENNA_6 (.DIODE(net477));
 sky130_fd_sc_hd__diode_2 ANTENNA_7 (.DIODE(net502));
 sky130_fd_sc_hd__diode_2 ANTENNA_8 (.DIODE(net562));
 sky130_fd_sc_hd__diode_2 ANTENNA_9 (.DIODE(\i2c_temp_word[11] ));
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_117 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_100_Left_217 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_100_Right_100 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_101_Left_218 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_101_Right_101 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_102_Left_219 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_102_Right_102 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_103_Left_220 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_103_Right_103 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_104_Left_221 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_104_Right_104 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_105_Left_222 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_105_Right_105 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_106_Left_223 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_106_Right_106 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_107_Left_224 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_107_Right_107 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_108_Left_225 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_108_Right_108 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_109_Left_226 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_109_Right_109 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_127 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_110_Left_227 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_110_Right_110 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_111_Left_228 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_111_Right_111 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_112_Left_229 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_112_Right_112 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_113_Left_230 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_113_Right_113 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_114_Left_231 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_114_Right_114 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_115_Left_232 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_115_Right_115 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_116_Left_233 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_116_Right_116 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_128 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_129 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_130 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_131 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_132 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_133 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_134 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_135 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_136 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_118 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_137 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_138 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_139 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_140 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_141 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_142 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_143 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_144 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Left_145 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Right_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Left_146 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Right_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_119 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Left_147 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Right_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Left_148 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Right_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Left_149 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Right_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Left_150 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Right_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Left_151 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Right_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Left_152 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Right_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Left_153 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Right_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Left_154 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Right_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Left_155 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_38_Right_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_39_Left_156 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_39_Right_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_120 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_40_Left_157 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_40_Right_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_41_Left_158 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_41_Right_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_42_Left_159 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_42_Right_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_43_Left_160 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_43_Right_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_44_Left_161 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_44_Right_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_45_Left_162 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_45_Right_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_46_Left_163 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_46_Right_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_47_Left_164 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_47_Right_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_48_Left_165 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_48_Right_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_49_Left_166 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_49_Right_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_121 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_50_Left_167 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_50_Right_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_51_Left_168 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_51_Right_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_52_Left_169 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_52_Right_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_53_Left_170 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_53_Right_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_54_Left_171 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_54_Right_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_55_Left_172 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_55_Right_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_56_Left_173 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_56_Right_56 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_57_Left_174 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_57_Right_57 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_58_Left_175 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_58_Right_58 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_59_Left_176 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_59_Right_59 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_122 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_60_Left_177 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_60_Right_60 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_61_Left_178 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_61_Right_61 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_62_Left_179 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_62_Right_62 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_63_Left_180 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_63_Right_63 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_64_Left_181 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_64_Right_64 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_65_Left_182 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_65_Right_65 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_66_Left_183 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_66_Right_66 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_67_Left_184 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_67_Right_67 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_68_Left_185 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_68_Right_68 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_69_Left_186 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_69_Right_69 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_123 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_70_Left_187 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_70_Right_70 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_71_Left_188 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_71_Right_71 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_72_Left_189 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_72_Right_72 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_73_Left_190 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_73_Right_73 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_74_Left_191 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_74_Right_74 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_75_Left_192 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_75_Right_75 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_76_Left_193 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_76_Right_76 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_77_Left_194 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_77_Right_77 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_78_Left_195 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_78_Right_78 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_79_Left_196 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_79_Right_79 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_124 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_80_Left_197 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_80_Right_80 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_81_Left_198 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_81_Right_81 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_82_Left_199 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_82_Right_82 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_83_Left_200 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_83_Right_83 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_84_Left_201 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_84_Right_84 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_85_Left_202 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_85_Right_85 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_86_Left_203 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_86_Right_86 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_87_Left_204 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_87_Right_87 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_88_Left_205 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_88_Right_88 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_89_Left_206 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_89_Right_89 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_125 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_90_Left_207 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_90_Right_90 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_91_Left_208 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_91_Right_91 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_92_Left_209 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_92_Right_92 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_93_Left_210 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_93_Right_93 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_94_Left_211 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_94_Right_94 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_95_Left_212 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_95_Right_95 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_96_Left_213 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_96_Right_96 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_97_Left_214 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_97_Right_97 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_98_Left_215 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_98_Right_98 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_99_Left_216 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_99_Right_99 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_126 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1446 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1447 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1448 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1449 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1450 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1451 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1452 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1453 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1454 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1455 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1456 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_100_1457 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1458 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1459 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1460 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1461 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1462 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1463 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1464 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1465 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1466 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1467 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1468 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_101_1469 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1470 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1471 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1472 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1473 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1474 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1475 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1476 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1477 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1478 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1479 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1480 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_102_1481 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1482 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1483 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1484 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1485 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1486 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1487 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1488 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1489 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1490 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1491 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1492 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_103_1493 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1494 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1495 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1496 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1497 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1498 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1499 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1500 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1501 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1502 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1503 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1504 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_104_1505 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1506 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1507 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1508 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1509 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1510 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1511 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1512 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1513 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1514 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1515 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1516 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_105_1517 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1518 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1519 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1520 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1521 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1522 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1523 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1524 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1525 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1526 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1527 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1528 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_106_1529 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1530 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1531 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1532 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1533 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1534 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1535 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1536 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1537 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1538 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1539 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1540 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_107_1541 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1542 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1543 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1544 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1545 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1546 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1547 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1548 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1549 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1550 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1551 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1552 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_108_1553 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1554 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1555 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1556 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1557 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1558 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1559 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1560 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1561 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1562 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1563 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1564 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_109_1565 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_366 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_367 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_368 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_369 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_370 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_371 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_372 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_373 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_374 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_375 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_376 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_377 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1566 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1567 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1568 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1569 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1570 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1571 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1572 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1573 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1574 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1575 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1576 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_110_1577 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1578 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1579 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1580 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1581 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1582 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1583 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1584 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1585 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1586 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1587 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1588 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_111_1589 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1590 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1591 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1592 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1593 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1594 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1595 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1596 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1597 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1598 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1599 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1600 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_112_1601 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1602 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1603 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1604 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1605 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1606 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1607 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1608 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1609 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1610 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1611 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1612 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_113_1613 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1614 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1615 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1616 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1617 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1618 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1619 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1620 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1621 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1622 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1623 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1624 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_114_1625 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1626 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1627 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1628 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1629 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1630 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1631 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1632 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1633 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1634 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1635 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1636 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_115_1637 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1638 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1639 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1640 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1641 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1642 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1643 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1644 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1645 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1646 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1647 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1648 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1649 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1650 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1651 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1652 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1653 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1654 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1655 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1656 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1657 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1658 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1659 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1660 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_116_1661 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_378 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_379 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_380 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_381 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_382 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_383 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_384 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_385 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_386 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_387 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_388 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_389 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_390 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_391 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_392 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_393 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_394 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_395 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_396 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_397 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_398 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_399 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_400 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_401 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_402 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_403 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_404 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_405 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_406 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_407 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_408 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_409 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_410 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_411 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_412 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_413 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_414 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_415 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_416 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_417 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_418 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_419 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_420 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_421 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_422 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_423 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_424 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_425 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_426 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_427 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_428 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_429 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_430 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_431 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_432 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_433 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_434 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_435 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_436 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_437 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_438 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_439 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_440 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_441 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_442 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_443 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_444 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_445 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_446 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_447 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_448 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_449 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_450 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_451 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_452 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_453 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_454 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_455 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_456 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_457 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_458 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_459 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_460 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_461 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_462 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_463 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_464 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_465 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_466 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_467 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_468 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_469 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_470 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_471 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_472 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_473 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_474 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_475 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_476 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_477 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_478 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_479 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_480 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_481 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_482 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_483 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_484 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_485 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_486 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_487 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_488 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_489 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_490 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_491 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_492 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_493 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_494 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_495 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_496 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_497 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_498 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_499 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_500 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_501 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_502 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_503 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_504 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_505 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_506 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_507 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_508 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_509 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_510 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_511 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_512 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_513 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_514 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_515 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_516 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_517 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_518 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_519 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_520 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_521 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_522 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_523 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_524 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_525 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_526 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_527 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_528 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_529 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_530 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_531 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_532 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_533 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_534 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_535 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_536 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_537 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_538 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_539 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_540 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_541 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_542 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_543 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_544 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_545 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_546 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_547 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_548 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_549 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_550 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_551 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_552 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_553 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_554 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_555 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_556 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_557 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_558 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_559 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_560 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_561 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_562 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_563 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_564 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_565 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_566 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_567 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_568 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_569 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_570 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_571 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_572 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_573 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_574 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_575 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_576 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_577 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_578 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_579 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_580 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_581 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_582 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_583 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_584 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_585 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_586 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_587 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_588 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_589 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_590 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_591 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_592 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_593 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_594 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_595 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_596 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_597 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_598 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_599 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_600 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_601 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_602 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_603 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_604 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_605 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_606 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_607 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_608 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_609 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_610 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_611 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_612 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_613 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_614 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_615 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_616 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_617 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_618 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_619 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_620 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_621 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_622 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_623 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_624 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_625 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_626 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_627 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_628 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_629 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_630 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_631 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_632 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_633 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_634 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_635 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_636 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_637 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_638 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_639 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_640 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_641 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_642 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_643 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_644 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_645 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_646 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_647 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_648 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_649 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_650 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_651 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_652 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_653 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_654 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_655 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_656 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_657 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_658 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_659 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_660 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_661 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_662 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_663 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_664 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_665 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_666 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_667 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_668 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_669 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_670 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_671 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_672 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_673 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_674 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_675 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_676 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_677 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_678 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_679 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_680 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_681 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_682 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_683 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_684 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_685 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_686 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_687 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_688 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_689 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_690 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_691 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_692 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_693 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_694 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_695 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_696 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_697 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_698 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_699 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_700 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_701 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_702 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_703 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_704 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_705 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_706 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_707 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_708 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_709 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_710 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_711 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_712 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_38_713 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_714 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_715 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_716 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_717 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_718 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_719 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_720 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_721 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_722 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_723 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_724 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_39_725 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_288 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_289 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_290 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_291 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_292 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_293 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_726 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_727 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_728 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_729 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_730 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_731 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_732 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_733 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_734 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_735 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_736 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_40_737 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_738 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_739 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_740 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_741 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_742 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_743 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_744 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_745 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_746 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_747 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_748 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_41_749 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_750 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_751 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_752 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_753 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_754 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_755 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_756 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_757 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_758 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_759 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_760 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_42_761 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_762 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_763 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_764 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_765 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_766 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_767 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_768 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_769 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_770 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_771 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_772 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_43_773 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_774 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_775 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_776 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_777 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_778 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_779 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_780 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_781 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_782 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_783 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_784 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_44_785 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_786 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_787 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_788 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_789 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_790 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_791 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_792 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_793 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_794 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_795 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_796 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_45_797 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_798 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_799 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_800 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_801 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_802 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_803 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_804 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_805 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_806 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_807 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_808 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_46_809 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_810 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_811 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_812 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_813 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_814 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_815 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_816 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_817 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_818 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_819 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_820 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_47_821 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_822 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_823 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_824 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_825 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_826 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_827 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_828 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_829 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_830 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_831 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_832 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_48_833 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_834 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_835 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_836 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_837 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_838 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_839 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_840 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_841 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_842 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_843 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_844 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_49_845 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_294 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_295 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_296 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_297 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_298 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_299 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_300 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_301 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_302 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_303 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_304 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_305 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_846 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_847 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_848 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_849 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_850 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_851 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_852 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_853 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_854 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_855 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_856 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_50_857 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_858 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_859 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_860 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_861 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_862 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_863 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_864 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_865 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_866 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_867 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_868 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_51_869 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_870 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_871 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_872 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_873 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_874 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_875 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_876 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_877 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_878 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_879 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_880 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_52_881 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_882 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_883 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_884 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_885 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_886 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_887 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_888 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_889 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_890 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_891 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_892 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_53_893 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_894 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_895 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_896 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_897 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_898 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_899 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_900 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_901 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_902 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_903 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_904 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_54_905 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_906 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_907 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_908 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_909 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_910 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_911 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_912 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_913 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_914 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_915 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_916 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_55_917 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_918 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_919 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_920 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_921 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_922 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_923 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_924 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_925 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_926 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_927 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_928 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_56_929 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_930 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_931 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_932 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_933 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_934 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_935 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_936 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_937 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_938 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_939 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_940 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_57_941 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_942 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_943 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_944 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_945 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_946 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_947 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_948 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_949 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_950 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_951 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_952 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_58_953 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_954 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_955 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_956 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_957 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_958 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_959 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_960 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_961 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_962 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_963 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_964 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_59_965 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_306 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_307 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_308 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_309 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_310 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_311 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_312 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_313 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_314 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_315 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_316 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_317 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_966 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_967 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_968 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_969 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_970 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_971 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_972 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_973 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_974 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_975 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_976 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_60_977 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_978 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_979 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_980 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_981 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_982 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_983 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_984 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_985 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_986 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_987 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_988 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_61_989 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_1000 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_1001 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_990 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_991 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_992 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_993 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_994 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_995 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_996 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_997 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_998 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_62_999 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1002 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1003 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1004 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1005 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1006 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1007 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1008 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1009 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1010 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1011 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1012 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_63_1013 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1014 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1015 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1016 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1017 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1018 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1019 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1020 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1021 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1022 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1023 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1024 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_64_1025 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1026 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1027 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1028 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1029 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1030 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1031 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1032 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1033 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1034 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1035 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1036 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_65_1037 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1038 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1039 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1040 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1041 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1042 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1043 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1044 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1045 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1046 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1047 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1048 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_66_1049 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1050 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1051 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1052 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1053 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1054 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1055 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1056 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1057 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1058 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1059 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1060 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_67_1061 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1062 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1063 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1064 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1065 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1066 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1067 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1068 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1069 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1070 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1071 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1072 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_68_1073 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1074 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1075 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1076 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1077 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1078 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1079 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1080 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1081 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1082 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1083 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1084 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_69_1085 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_318 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_319 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_320 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_321 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_322 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_323 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_324 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_325 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_326 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_327 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_328 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_329 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1086 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1087 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1088 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1089 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1090 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1091 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1092 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1093 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1094 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1095 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1096 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_70_1097 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1098 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1099 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_71_1109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_72_1121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_73_1133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1137 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_74_1145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1146 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_75_1157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_76_1169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_77_1181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_78_1193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1199 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1200 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1201 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1202 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1203 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1204 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_79_1205 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_330 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_331 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_332 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_333 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_334 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_335 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_336 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_337 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_338 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_339 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_340 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_341 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1206 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1207 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1208 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1209 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1210 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1211 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1212 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1213 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1214 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1215 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1216 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_80_1217 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1218 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1219 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1220 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1221 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1222 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1223 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1224 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1225 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1226 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1227 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1228 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_81_1229 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1230 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1231 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1232 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1233 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_82_1241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_83_1253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_84_1265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_85_1277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1288 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_86_1289 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1290 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1291 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1292 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1293 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1294 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1295 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1296 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1297 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1298 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1299 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1300 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_87_1301 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1302 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1303 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1304 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1305 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1306 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1307 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1308 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1309 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1310 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1311 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1312 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_88_1313 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1314 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1315 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1316 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1317 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1318 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1319 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1320 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1321 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1322 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1323 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1324 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_89_1325 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_342 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_343 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_344 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_345 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_346 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_347 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_348 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_349 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_350 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_351 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_352 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_353 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1326 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1327 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1328 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1329 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1330 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1331 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1332 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1333 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1334 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1335 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1336 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_90_1337 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1338 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1339 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1340 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1341 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1342 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1343 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1344 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1345 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1346 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1347 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1348 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_91_1349 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1350 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1351 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1352 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1353 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1354 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1355 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1356 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1357 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1358 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1359 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1360 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_92_1361 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1362 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1363 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1364 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1365 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1366 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1367 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1368 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1369 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1370 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1371 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1372 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_93_1373 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1374 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1375 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1376 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1377 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1378 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1379 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1380 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1381 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1382 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1383 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1384 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_94_1385 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1386 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1387 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1388 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1389 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1390 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1391 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1392 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1393 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1394 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1395 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1396 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_95_1397 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1398 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1399 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1400 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1401 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1402 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1403 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1404 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1405 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1406 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1407 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1408 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_96_1409 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1410 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1411 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1412 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1413 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1414 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1415 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1416 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1417 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1418 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1419 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1420 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_97_1421 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1422 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1423 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1424 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1425 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1426 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1427 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1428 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1429 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1430 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1431 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1432 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_98_1433 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1434 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1435 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1436 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1437 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1438 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1439 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1440 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1441 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1442 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1443 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1444 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_99_1445 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_354 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_355 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_356 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_357 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_358 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_359 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_360 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_361 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_362 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_363 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_364 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_365 ();
 sky130_fd_sc_hd__inv_2 _2462_ (.A(tx_busy),
    .Y(_0725_));
 sky130_fd_sc_hd__inv_2 _2463_ (.A(i2c_done),
    .Y(_0726_));
 sky130_fd_sc_hd__inv_2 _2464_ (.A(net201),
    .Y(_0727_));
 sky130_fd_sc_hd__inv_2 _2465_ (.A(rx_valid),
    .Y(_0728_));
 sky130_fd_sc_hd__inv_2 _2466_ (.A(net205),
    .Y(_0729_));
 sky130_fd_sc_hd__inv_2 _2467_ (.A(\ema_y[14] ),
    .Y(_0730_));
 sky130_fd_sc_hd__inv_2 _2468_ (.A(\ema_y[13] ),
    .Y(_0731_));
 sky130_fd_sc_hd__inv_2 _2469_ (.A(\r_alarm_high_warn[12] ),
    .Y(_0732_));
 sky130_fd_sc_hd__inv_2 _2470_ (.A(\ema_y[12] ),
    .Y(_0733_));
 sky130_fd_sc_hd__inv_2 _2471_ (.A(\r_alarm_high_warn[11] ),
    .Y(_0734_));
 sky130_fd_sc_hd__inv_2 _2472_ (.A(\ema_y[11] ),
    .Y(_0735_));
 sky130_fd_sc_hd__inv_2 _2473_ (.A(\ema_y[10] ),
    .Y(_0736_));
 sky130_fd_sc_hd__inv_2 _2474_ (.A(\ema_y[9] ),
    .Y(_0737_));
 sky130_fd_sc_hd__inv_2 _2475_ (.A(\ema_y[8] ),
    .Y(_0738_));
 sky130_fd_sc_hd__inv_2 _2476_ (.A(\ema_y[7] ),
    .Y(_0739_));
 sky130_fd_sc_hd__inv_2 _2477_ (.A(net207),
    .Y(_0740_));
 sky130_fd_sc_hd__inv_2 _2478_ (.A(\ema_y[5] ),
    .Y(_0741_));
 sky130_fd_sc_hd__inv_2 _2479_ (.A(\ema_y[4] ),
    .Y(_0742_));
 sky130_fd_sc_hd__inv_2 _2480_ (.A(\r_alarm_high_warn[3] ),
    .Y(_0743_));
 sky130_fd_sc_hd__inv_2 _2481_ (.A(\ema_y[3] ),
    .Y(_0744_));
 sky130_fd_sc_hd__inv_2 _2482_ (.A(\ema_y[2] ),
    .Y(_0745_));
 sky130_fd_sc_hd__inv_2 _2483_ (.A(\ema_y[1] ),
    .Y(_0746_));
 sky130_fd_sc_hd__inv_2 _2484_ (.A(\ema_y[0] ),
    .Y(_0747_));
 sky130_fd_sc_hd__inv_2 _2485_ (.A(\r_alarm_low_warn[3] ),
    .Y(_0748_));
 sky130_fd_sc_hd__inv_2 _2486_ (.A(\r_alarm_low_warn[15] ),
    .Y(_0749_));
 sky130_fd_sc_hd__inv_2 _2487_ (.A(\r_alarm_low_warn[10] ),
    .Y(_0750_));
 sky130_fd_sc_hd__inv_2 _2488_ (.A(\r_alarm_low_warn[8] ),
    .Y(_0751_));
 sky130_fd_sc_hd__inv_2 _2489_ (.A(net5),
    .Y(_0752_));
 sky130_fd_sc_hd__inv_2 _2490_ (.A(\i2c_retry[7] ),
    .Y(_0753_));
 sky130_fd_sc_hd__inv_2 _2491_ (.A(\i2c_retry[6] ),
    .Y(_0754_));
 sky130_fd_sc_hd__inv_2 _2492_ (.A(\i2c_retry[5] ),
    .Y(_0755_));
 sky130_fd_sc_hd__inv_2 _2493_ (.A(\i2c_retry[4] ),
    .Y(_0756_));
 sky130_fd_sc_hd__inv_2 _2494_ (.A(\i2c_retry[3] ),
    .Y(_0757_));
 sky130_fd_sc_hd__inv_2 _2495_ (.A(\u_i2c.attempt[3] ),
    .Y(_0758_));
 sky130_fd_sc_hd__inv_2 _2496_ (.A(\i2c_retry[2] ),
    .Y(_0759_));
 sky130_fd_sc_hd__inv_2 _2497_ (.A(\i2c_retry[1] ),
    .Y(_0760_));
 sky130_fd_sc_hd__inv_2 _2498_ (.A(\i2c_retry[0] ),
    .Y(_0761_));
 sky130_fd_sc_hd__inv_2 _2499_ (.A(net717),
    .Y(_0762_));
 sky130_fd_sc_hd__inv_2 _2500_ (.A(\u_i2c.ack_bit ),
    .Y(_0763_));
 sky130_fd_sc_hd__inv_2 _2501_ (.A(net827),
    .Y(_0764_));
 sky130_fd_sc_hd__inv_2 _2502_ (.A(\u_rx.rx_sync ),
    .Y(_0765_));
 sky130_fd_sc_hd__inv_2 _2503_ (.A(net200),
    .Y(_0766_));
 sky130_fd_sc_hd__inv_2 _2504_ (.A(alarm_valid),
    .Y(_0767_));
 sky130_fd_sc_hd__inv_2 _2505_ (.A(net202),
    .Y(_0768_));
 sky130_fd_sc_hd__inv_2 _2506_ (.A(\max_q[0] ),
    .Y(_0769_));
 sky130_fd_sc_hd__inv_2 _2507_ (.A(\max_q[15] ),
    .Y(_0770_));
 sky130_fd_sc_hd__inv_2 _2508_ (.A(\max_q[7] ),
    .Y(_0771_));
 sky130_fd_sc_hd__inv_2 _2509_ (.A(\max_q[6] ),
    .Y(_0772_));
 sky130_fd_sc_hd__inv_2 _2510_ (.A(\max_q[5] ),
    .Y(_0773_));
 sky130_fd_sc_hd__inv_2 _2511_ (.A(\max_q[1] ),
    .Y(_0774_));
 sky130_fd_sc_hd__inv_2 _2512_ (.A(\r_error_cnt[5] ),
    .Y(_0775_));
 sky130_fd_sc_hd__inv_2 _2513_ (.A(\r_error_cnt[9] ),
    .Y(_0776_));
 sky130_fd_sc_hd__inv_2 _2514_ (.A(\r_error_cnt[11] ),
    .Y(_0777_));
 sky130_fd_sc_hd__inv_2 _2515_ (.A(\r_error_cnt[13] ),
    .Y(_0778_));
 sky130_fd_sc_hd__inv_2 _2516_ (.A(\r_error_cnt[15] ),
    .Y(_0779_));
 sky130_fd_sc_hd__inv_2 _2517_ (.A(\r_error_cnt[17] ),
    .Y(_0780_));
 sky130_fd_sc_hd__inv_2 _2518_ (.A(\r_error_cnt[28] ),
    .Y(_0781_));
 sky130_fd_sc_hd__inv_2 _2519_ (.A(\r_sample_cnt[2] ),
    .Y(_0782_));
 sky130_fd_sc_hd__inv_2 _2520_ (.A(net874),
    .Y(_0783_));
 sky130_fd_sc_hd__inv_2 _2521_ (.A(\r_sample_cnt[17] ),
    .Y(_0784_));
 sky130_fd_sc_hd__inv_2 _2522_ (.A(\r_sample_cnt[20] ),
    .Y(_0785_));
 sky130_fd_sc_hd__inv_2 _2523_ (.A(net922),
    .Y(_0786_));
 sky130_fd_sc_hd__inv_2 _2524_ (.A(\wr_data[31] ),
    .Y(_0787_));
 sky130_fd_sc_hd__inv_2 _2525_ (.A(\u_i2c.wd[7] ),
    .Y(_0788_));
 sky130_fd_sc_hd__inv_2 _2526_ (.A(\u_i2c.wd[6] ),
    .Y(_0789_));
 sky130_fd_sc_hd__inv_2 _2527_ (.A(\u_i2c.wd[5] ),
    .Y(_0790_));
 sky130_fd_sc_hd__inv_2 _2528_ (.A(\u_i2c.wd[4] ),
    .Y(_0791_));
 sky130_fd_sc_hd__inv_2 _2529_ (.A(\u_i2c.wd[3] ),
    .Y(_0792_));
 sky130_fd_sc_hd__inv_2 _2530_ (.A(\u_i2c.wd[2] ),
    .Y(_0793_));
 sky130_fd_sc_hd__inv_2 _2531_ (.A(\u_i2c.wd[1] ),
    .Y(_0794_));
 sky130_fd_sc_hd__inv_2 _2532_ (.A(\u_i2c.shreg[7] ),
    .Y(_0795_));
 sky130_fd_sc_hd__or3_2 _2533_ (.A(\u_rx.cnt[0] ),
    .B(\u_rx.cnt[1] ),
    .C(\u_rx.cnt[2] ),
    .X(_0796_));
 sky130_fd_sc_hd__or4_2 _2534_ (.A(\u_rx.cnt[0] ),
    .B(\u_rx.cnt[1] ),
    .C(\u_rx.cnt[2] ),
    .D(\u_rx.cnt[3] ),
    .X(_0797_));
 sky130_fd_sc_hd__or3_2 _2535_ (.A(\u_rx.cnt[4] ),
    .B(\u_rx.cnt[5] ),
    .C(_0797_),
    .X(_0798_));
 sky130_fd_sc_hd__or2_2 _2536_ (.A(\u_rx.cnt[6] ),
    .B(_0798_),
    .X(_0799_));
 sky130_fd_sc_hd__or3_2 _2537_ (.A(\u_rx.cnt[7] ),
    .B(\u_rx.cnt[8] ),
    .C(_0799_),
    .X(_0800_));
 sky130_fd_sc_hd__or2_2 _2538_ (.A(\u_rx.cnt[9] ),
    .B(_0800_),
    .X(_0801_));
 sky130_fd_sc_hd__nor2_2 _2539_ (.A(\u_rx.cnt[10] ),
    .B(_0801_),
    .Y(_0802_));
 sky130_fd_sc_hd__or3_2 _2540_ (.A(\u_rx.cnt[10] ),
    .B(\u_rx.cnt[11] ),
    .C(_0801_),
    .X(_0803_));
 sky130_fd_sc_hd__or3_2 _2541_ (.A(\u_rx.cnt[12] ),
    .B(\u_rx.cnt[13] ),
    .C(_0803_),
    .X(_0804_));
 sky130_fd_sc_hd__nor2_2 _2542_ (.A(\u_rx.cnt[14] ),
    .B(_0804_),
    .Y(_0805_));
 sky130_fd_sc_hd__or2_2 _2543_ (.A(\u_rx.cnt[14] ),
    .B(_0804_),
    .X(_0806_));
 sky130_fd_sc_hd__nor2_2 _2544_ (.A(\u_rx.cnt[15] ),
    .B(_0806_),
    .Y(_0807_));
 sky130_fd_sc_hd__or2_2 _2545_ (.A(\u_rx.cnt[15] ),
    .B(_0806_),
    .X(_0808_));
 sky130_fd_sc_hd__and2_2 _2546_ (.A(net522),
    .B(_0807_),
    .X(_0123_));
 sky130_fd_sc_hd__o21a_2 _2547_ (.A1(net442),
    .A2(\resp_st[3] ),
    .B1(net656),
    .X(_0122_));
 sky130_fd_sc_hd__and3_2 _2548_ (.A(\i2c_temp_word[12] ),
    .B(\i2c_temp_word[10] ),
    .C(\i2c_temp_word[11] ),
    .X(_0809_));
 sky130_fd_sc_hd__nor4b_4 _2549_ (.A(\i2c_temp_word[14] ),
    .B(\i2c_temp_word[13] ),
    .C(_0809_),
    .D_N(\i2c_temp_word[15] ),
    .Y(_0810_));
 sky130_fd_sc_hd__or4b_2 _2550_ (.A(\i2c_temp_word[14] ),
    .B(\i2c_temp_word[13] ),
    .C(_0809_),
    .D_N(\i2c_temp_word[15] ),
    .X(_0811_));
 sky130_fd_sc_hd__nor4b_2 _2551_ (.A(\wr_addr[7] ),
    .B(\wr_addr[6] ),
    .C(\wr_addr[8] ),
    .D_N(wr_en),
    .Y(_0812_));
 sky130_fd_sc_hd__nor2_2 _2552_ (.A(\wr_addr[5] ),
    .B(\wr_addr[4] ),
    .Y(_0813_));
 sky130_fd_sc_hd__and4b_2 _2553_ (.A_N(\wr_addr[3] ),
    .B(net185),
    .C(_0813_),
    .D(\wr_addr[2] ),
    .X(_0814_));
 sky130_fd_sc_hd__inv_2 _2554_ (.A(_0814_),
    .Y(_0815_));
 sky130_fd_sc_hd__and2_2 _2555_ (.A(\wr_data[1] ),
    .B(_0814_),
    .X(_0816_));
 sky130_fd_sc_hd__nand2_2 _2556_ (.A(\wr_data[1] ),
    .B(_0814_),
    .Y(_0817_));
 sky130_fd_sc_hd__and2_2 _2557_ (.A(\qstate[2] ),
    .B(net107),
    .X(_0818_));
 sky130_fd_sc_hd__and2_2 _2558_ (.A(\qstate[2] ),
    .B(_0811_),
    .X(_0819_));
 sky130_fd_sc_hd__nand2_2 _2559_ (.A(\qstate[2] ),
    .B(_0811_),
    .Y(_0820_));
 sky130_fd_sc_hd__nor2_2 _2560_ (.A(net110),
    .B(_0820_),
    .Y(_0121_));
 sky130_fd_sc_hd__and2_2 _2561_ (.A(i2c_done),
    .B(\qstate[3] ),
    .X(_0821_));
 sky130_fd_sc_hd__nand2_2 _2562_ (.A(i2c_done),
    .B(\qstate[3] ),
    .Y(_0822_));
 sky130_fd_sc_hd__nor2_2 _2563_ (.A(i2c_err_timeout),
    .B(i2c_err_nack),
    .Y(_0823_));
 sky130_fd_sc_hd__and3_2 _2564_ (.A(net107),
    .B(_0821_),
    .C(_0823_),
    .X(_0120_));
 sky130_fd_sc_hd__nor2_2 _2565_ (.A(net198),
    .B(net112),
    .Y(_0119_));
 sky130_fd_sc_hd__nand2b_2 _2566_ (.A_N(\br_state[1] ),
    .B(\br_state[2] ),
    .Y(_0824_));
 sky130_fd_sc_hd__nor3_2 _2567_ (.A(\br_state[0] ),
    .B(_0728_),
    .C(_0824_),
    .Y(_0118_));
 sky130_fd_sc_hd__nor3_2 _2568_ (.A(\u_i2c.state[0] ),
    .B(\u_i2c.state[1] ),
    .C(\u_i2c.state[2] ),
    .Y(_0825_));
 sky130_fd_sc_hd__or3_2 _2569_ (.A(\u_i2c.state[0] ),
    .B(\u_i2c.state[1] ),
    .C(\u_i2c.state[2] ),
    .X(_0826_));
 sky130_fd_sc_hd__and2_2 _2570_ (.A(\u_i2c.state[3] ),
    .B(_0825_),
    .X(_0140_));
 sky130_fd_sc_hd__and2_2 _2571_ (.A(_0766_),
    .B(tx_start),
    .X(_0827_));
 sky130_fd_sc_hd__nand2_2 _2572_ (.A(_0766_),
    .B(tx_start),
    .Y(_0828_));
 sky130_fd_sc_hd__nor2_2 _2573_ (.A(\u_tx.cnt[0] ),
    .B(\u_tx.cnt[1] ),
    .Y(_0829_));
 sky130_fd_sc_hd__or3_2 _2574_ (.A(\u_tx.cnt[0] ),
    .B(\u_tx.cnt[1] ),
    .C(\u_tx.cnt[2] ),
    .X(_0830_));
 sky130_fd_sc_hd__or2_2 _2575_ (.A(\u_tx.cnt[3] ),
    .B(_0830_),
    .X(_0831_));
 sky130_fd_sc_hd__or4_2 _2576_ (.A(\u_tx.cnt[4] ),
    .B(\u_tx.cnt[5] ),
    .C(\u_tx.cnt[6] ),
    .D(_0831_),
    .X(_0832_));
 sky130_fd_sc_hd__or4_2 _2577_ (.A(\u_tx.cnt[7] ),
    .B(\u_tx.cnt[8] ),
    .C(\u_tx.cnt[9] ),
    .D(_0832_),
    .X(_0833_));
 sky130_fd_sc_hd__or3_2 _2578_ (.A(\u_tx.cnt[10] ),
    .B(\u_tx.cnt[11] ),
    .C(_0833_),
    .X(_0834_));
 sky130_fd_sc_hd__or2_2 _2579_ (.A(\u_tx.cnt[12] ),
    .B(_0834_),
    .X(_0835_));
 sky130_fd_sc_hd__or2_2 _2580_ (.A(\u_tx.cnt[13] ),
    .B(_0835_),
    .X(_0836_));
 sky130_fd_sc_hd__or2_2 _2581_ (.A(\u_tx.cnt[14] ),
    .B(_0836_),
    .X(_0837_));
 sky130_fd_sc_hd__o21a_2 _2582_ (.A1(\u_tx.cnt[15] ),
    .A2(_0837_),
    .B1(net200),
    .X(_0838_));
 sky130_fd_sc_hd__inv_2 _2583_ (.A(_0838_),
    .Y(_0839_));
 sky130_fd_sc_hd__or4bb_2 _2584_ (.A(\u_tx.bitidx[1] ),
    .B(\u_tx.bitidx[2] ),
    .C_N(\u_tx.bitidx[3] ),
    .D_N(\u_tx.bitidx[0] ),
    .X(_0840_));
 sky130_fd_sc_hd__a21o_2 _2585_ (.A1(net200),
    .A2(_0840_),
    .B1(_0838_),
    .X(_0841_));
 sky130_fd_sc_hd__nor2_2 _2586_ (.A(_0827_),
    .B(_0841_),
    .Y(_0842_));
 sky130_fd_sc_hd__inv_2 _2587_ (.A(net31),
    .Y(_0724_));
 sky130_fd_sc_hd__or4_2 _2588_ (.A(\br_state[2] ),
    .B(\br_state[1] ),
    .C(\br_state[0] ),
    .D(_0728_),
    .X(_0843_));
 sky130_fd_sc_hd__nor2_2 _2589_ (.A(\u_rx.data[7] ),
    .B(_0843_),
    .Y(_0117_));
 sky130_fd_sc_hd__nand2_2 _2590_ (.A(\u_rx.bitidx[1] ),
    .B(\u_rx.bitidx[0] ),
    .Y(_0844_));
 sky130_fd_sc_hd__nand3_2 _2591_ (.A(\u_rx.bitidx[1] ),
    .B(\u_rx.bitidx[0] ),
    .C(\u_rx.bitidx[2] ),
    .Y(_0845_));
 sky130_fd_sc_hd__or3_2 _2592_ (.A(\u_rx.bitidx[3] ),
    .B(_0808_),
    .C(_0845_),
    .X(_0846_));
 sky130_fd_sc_hd__nand2_2 _2593_ (.A(\u_rx.state[1] ),
    .B(_0807_),
    .Y(_0847_));
 sky130_fd_sc_hd__nor3_2 _2594_ (.A(\u_rx.bitidx[3] ),
    .B(_0845_),
    .C(_0847_),
    .Y(_0848_));
 sky130_fd_sc_hd__a21o_2 _2595_ (.A1(net522),
    .A2(_0808_),
    .B1(_0848_),
    .X(_0137_));
 sky130_fd_sc_hd__nand2_2 _2596_ (.A(net866),
    .B(_0765_),
    .Y(_0849_));
 sky130_fd_sc_hd__a32o_2 _2597_ (.A1(\u_rx.state[0] ),
    .A2(\u_rx.rx_prev ),
    .A3(_0765_),
    .B1(_0808_),
    .B2(net752),
    .X(_0136_));
 sky130_fd_sc_hd__nand2_2 _2598_ (.A(\u_rx.state[2] ),
    .B(_0807_),
    .Y(_0850_));
 sky130_fd_sc_hd__a2bb2o_2 _2599_ (.A1_N(\u_rx.rx_sync ),
    .A2_N(_0850_),
    .B1(_0846_),
    .B2(net472),
    .X(_0135_));
 sky130_fd_sc_hd__nor2_2 _2600_ (.A(_0765_),
    .B(_0850_),
    .Y(_0851_));
 sky130_fd_sc_hd__a211o_2 _2601_ (.A1(\u_rx.state[0] ),
    .A2(_0849_),
    .B1(_0851_),
    .C1(_0123_),
    .X(_0134_));
 sky130_fd_sc_hd__or2_2 _2602_ (.A(\u_i2c.state[2] ),
    .B(\u_i2c.state[3] ),
    .X(_0852_));
 sky130_fd_sc_hd__nand2_2 _2603_ (.A(\u_i2c.state[0] ),
    .B(\u_i2c.state[1] ),
    .Y(_0853_));
 sky130_fd_sc_hd__nor2_2 _2604_ (.A(_0852_),
    .B(_0853_),
    .Y(_0854_));
 sky130_fd_sc_hd__or2_2 _2605_ (.A(_0852_),
    .B(_0853_),
    .X(_0855_));
 sky130_fd_sc_hd__and3_2 _2606_ (.A(\u_i2c.t[5] ),
    .B(\u_i2c.t[4] ),
    .C(\u_i2c.t[6] ),
    .X(_0856_));
 sky130_fd_sc_hd__nand2_2 _2607_ (.A(\u_i2c.t[7] ),
    .B(_0856_),
    .Y(_0857_));
 sky130_fd_sc_hd__or4_2 _2608_ (.A(\u_i2c.t[13] ),
    .B(\u_i2c.t[12] ),
    .C(\u_i2c.t[14] ),
    .D(\u_i2c.t[15] ),
    .X(_0858_));
 sky130_fd_sc_hd__or4b_2 _2609_ (.A(\u_i2c.t[3] ),
    .B(\u_i2c.t[2] ),
    .C(\u_i2c.t[9] ),
    .D_N(\u_i2c.t[8] ),
    .X(_0859_));
 sky130_fd_sc_hd__nand2_2 _2610_ (.A(\u_i2c.t[0] ),
    .B(\u_i2c.t[1] ),
    .Y(_0860_));
 sky130_fd_sc_hd__or3_2 _2611_ (.A(\u_i2c.t[10] ),
    .B(\u_i2c.t[11] ),
    .C(_0860_),
    .X(_0861_));
 sky130_fd_sc_hd__nor4_2 _2612_ (.A(_0857_),
    .B(_0858_),
    .C(_0859_),
    .D(_0861_),
    .Y(_0862_));
 sky130_fd_sc_hd__or4_2 _2613_ (.A(_0857_),
    .B(_0858_),
    .C(_0859_),
    .D(_0861_),
    .X(_0863_));
 sky130_fd_sc_hd__nor2_2 _2614_ (.A(_0855_),
    .B(_0863_),
    .Y(_0864_));
 sky130_fd_sc_hd__and3_2 _2615_ (.A(_0763_),
    .B(_0854_),
    .C(net99),
    .X(_0865_));
 sky130_fd_sc_hd__or3_2 _2616_ (.A(\u_i2c.t[2] ),
    .B(\u_i2c.t[9] ),
    .C(_0860_),
    .X(_0866_));
 sky130_fd_sc_hd__or4b_2 _2617_ (.A(\u_i2c.t[3] ),
    .B(\u_i2c.t[10] ),
    .C(\u_i2c.t[11] ),
    .D_N(\u_i2c.t[8] ),
    .X(_0867_));
 sky130_fd_sc_hd__or4_2 _2618_ (.A(_0857_),
    .B(_0858_),
    .C(_0866_),
    .D(_0867_),
    .X(_0868_));
 sky130_fd_sc_hd__a21o_2 _2619_ (.A1(\u_i2c.byte_step[2] ),
    .A2(_0865_),
    .B1(\u_i2c.byte_step[4] ),
    .X(_0869_));
 sky130_fd_sc_hd__nor3_2 _2620_ (.A(\u_i2c.state[3] ),
    .B(i2c_start),
    .C(_0826_),
    .Y(_0870_));
 sky130_fd_sc_hd__a21o_2 _2621_ (.A1(_0854_),
    .A2(_0863_),
    .B1(_0870_),
    .X(_0871_));
 sky130_fd_sc_hd__nand2b_2 _2622_ (.A_N(\u_i2c.state[3] ),
    .B(\u_i2c.state[2] ),
    .Y(_0872_));
 sky130_fd_sc_hd__nand2b_2 _2623_ (.A_N(\u_i2c.state[0] ),
    .B(\u_i2c.state[1] ),
    .Y(_0873_));
 sky130_fd_sc_hd__nor2_2 _2624_ (.A(_0872_),
    .B(_0873_),
    .Y(_0874_));
 sky130_fd_sc_hd__or2_2 _2625_ (.A(_0872_),
    .B(_0873_),
    .X(_0875_));
 sky130_fd_sc_hd__nand2b_2 _2626_ (.A_N(\u_i2c.state[1] ),
    .B(\u_i2c.state[0] ),
    .Y(_0876_));
 sky130_fd_sc_hd__nand2_2 _2627_ (.A(_0873_),
    .B(_0876_),
    .Y(_0877_));
 sky130_fd_sc_hd__or2_2 _2628_ (.A(_0852_),
    .B(_0877_),
    .X(_0878_));
 sky130_fd_sc_hd__nor2_2 _2629_ (.A(net99),
    .B(_0875_),
    .Y(_0879_));
 sky130_fd_sc_hd__a211o_2 _2630_ (.A1(_0875_),
    .A2(_0878_),
    .B1(_0879_),
    .C1(_0871_),
    .X(_0880_));
 sky130_fd_sc_hd__o22a_2 _2631_ (.A1(_0760_),
    .A2(\u_i2c.attempt[1] ),
    .B1(_0761_),
    .B2(\u_i2c.attempt[0] ),
    .X(_0881_));
 sky130_fd_sc_hd__a221o_2 _2632_ (.A1(_0759_),
    .A2(\u_i2c.attempt[2] ),
    .B1(_0760_),
    .B2(\u_i2c.attempt[1] ),
    .C1(_0881_),
    .X(_0882_));
 sky130_fd_sc_hd__o221a_2 _2633_ (.A1(_0757_),
    .A2(\u_i2c.attempt[3] ),
    .B1(_0759_),
    .B2(\u_i2c.attempt[2] ),
    .C1(_0882_),
    .X(_0883_));
 sky130_fd_sc_hd__a221o_2 _2634_ (.A1(\u_i2c.attempt[4] ),
    .A2(_0756_),
    .B1(_0757_),
    .B2(\u_i2c.attempt[3] ),
    .C1(_0883_),
    .X(_0884_));
 sky130_fd_sc_hd__o221a_2 _2635_ (.A1(_0755_),
    .A2(\u_i2c.attempt[5] ),
    .B1(\u_i2c.attempt[4] ),
    .B2(_0756_),
    .C1(_0884_),
    .X(_0885_));
 sky130_fd_sc_hd__a221o_2 _2636_ (.A1(_0754_),
    .A2(\u_i2c.attempt[6] ),
    .B1(_0755_),
    .B2(\u_i2c.attempt[5] ),
    .C1(_0885_),
    .X(_0886_));
 sky130_fd_sc_hd__o221a_2 _2637_ (.A1(_0753_),
    .A2(\u_i2c.attempt[7] ),
    .B1(_0754_),
    .B2(\u_i2c.attempt[6] ),
    .C1(_0886_),
    .X(_0887_));
 sky130_fd_sc_hd__a21o_2 _2638_ (.A1(_0753_),
    .A2(\u_i2c.attempt[7] ),
    .B1(_0887_),
    .X(_0888_));
 sky130_fd_sc_hd__a21oi_2 _2639_ (.A1(_0753_),
    .A2(\u_i2c.attempt[7] ),
    .B1(_0887_),
    .Y(_0889_));
 sky130_fd_sc_hd__and3_2 _2640_ (.A(\u_i2c.ack_bit ),
    .B(_0854_),
    .C(_0888_),
    .X(_0890_));
 sky130_fd_sc_hd__and2_2 _2641_ (.A(net99),
    .B(_0890_),
    .X(_0891_));
 sky130_fd_sc_hd__o31a_2 _2642_ (.A1(_0865_),
    .A2(_0880_),
    .A3(_0891_),
    .B1(_0869_),
    .X(_0133_));
 sky130_fd_sc_hd__or4_2 _2643_ (.A(_0871_),
    .B(_0874_),
    .C(_0878_),
    .D(_0891_),
    .X(_0892_));
 sky130_fd_sc_hd__a22o_2 _2644_ (.A1(\u_i2c.byte_step[0] ),
    .A2(_0865_),
    .B1(_0892_),
    .B2(net774),
    .X(_0132_));
 sky130_fd_sc_hd__a22o_2 _2645_ (.A1(net774),
    .A2(_0865_),
    .B1(_0892_),
    .B2(\u_i2c.byte_step[2] ),
    .X(_0131_));
 sky130_fd_sc_hd__and3b_2 _2646_ (.A_N(\u_i2c.state[3] ),
    .B(i2c_start),
    .C(_0825_),
    .X(_0893_));
 sky130_fd_sc_hd__or3b_2 _2647_ (.A(_0826_),
    .B(\u_i2c.state[3] ),
    .C_N(i2c_start),
    .X(_0894_));
 sky130_fd_sc_hd__a21oi_2 _2648_ (.A1(\u_i2c.ack_bit ),
    .A2(net99),
    .B1(_0853_),
    .Y(_0895_));
 sky130_fd_sc_hd__or3_2 _2649_ (.A(_0870_),
    .B(_0878_),
    .C(_0895_),
    .X(_0896_));
 sky130_fd_sc_hd__nor2_2 _2650_ (.A(_0888_),
    .B(_0896_),
    .Y(_0897_));
 sky130_fd_sc_hd__nor2_2 _2651_ (.A(net165),
    .B(_0897_),
    .Y(_0898_));
 sky130_fd_sc_hd__or2_2 _2652_ (.A(net165),
    .B(_0897_),
    .X(_0899_));
 sky130_fd_sc_hd__o21ai_2 _2653_ (.A1(_0762_),
    .A2(_0865_),
    .B1(_0898_),
    .Y(_0130_));
 sky130_fd_sc_hd__nand2_2 _2654_ (.A(rd_req),
    .B(\resp_st[0] ),
    .Y(_0900_));
 sky130_fd_sc_hd__nand2_2 _2655_ (.A(net203),
    .B(net202),
    .Y(_0901_));
 sky130_fd_sc_hd__nor2_2 _2656_ (.A(net819),
    .B(_0901_),
    .Y(_0902_));
 sky130_fd_sc_hd__nand2_2 _2657_ (.A(\resp_st[3] ),
    .B(_0725_),
    .Y(_0903_));
 sky130_fd_sc_hd__o21ai_2 _2658_ (.A1(_0902_),
    .A2(_0903_),
    .B1(net183),
    .Y(_0129_));
 sky130_fd_sc_hd__a21o_2 _2659_ (.A1(net442),
    .A2(_0725_),
    .B1(net359),
    .X(_0128_));
 sky130_fd_sc_hd__and2b_2 _2660_ (.A_N(rd_req),
    .B(\resp_st[0] ),
    .X(_0904_));
 sky130_fd_sc_hd__a31o_2 _2661_ (.A1(net908),
    .A2(_0725_),
    .A3(_0902_),
    .B1(_0904_),
    .X(_0127_));
 sky130_fd_sc_hd__nand2_2 _2662_ (.A(\qstate[2] ),
    .B(net176),
    .Y(_0905_));
 sky130_fd_sc_hd__o21a_2 _2663_ (.A1(_0822_),
    .A2(_0823_),
    .B1(_0905_),
    .X(_0906_));
 sky130_fd_sc_hd__o21ai_2 _2664_ (.A1(_0822_),
    .A2(_0823_),
    .B1(_0905_),
    .Y(_0907_));
 sky130_fd_sc_hd__nor2_2 _2665_ (.A(net110),
    .B(net83),
    .Y(_0908_));
 sky130_fd_sc_hd__nor2_2 _2666_ (.A(net187),
    .B(net111),
    .Y(_0909_));
 sky130_fd_sc_hd__nand2_2 _2667_ (.A(alarm_valid),
    .B(net106),
    .Y(_0910_));
 sky130_fd_sc_hd__or2_2 _2668_ (.A(_0908_),
    .B(_0909_),
    .X(_0126_));
 sky130_fd_sc_hd__nand2_2 _2669_ (.A(\ms_cnt[0] ),
    .B(\ms_cnt[1] ),
    .Y(_0911_));
 sky130_fd_sc_hd__and4_2 _2670_ (.A(\ms_cnt[3] ),
    .B(\ms_cnt[2] ),
    .C(\ms_cnt[0] ),
    .D(\ms_cnt[1] ),
    .X(_0912_));
 sky130_fd_sc_hd__and3_2 _2671_ (.A(\ms_cnt[5] ),
    .B(\ms_cnt[4] ),
    .C(_0912_),
    .X(_0913_));
 sky130_fd_sc_hd__and2_2 _2672_ (.A(\ms_cnt[7] ),
    .B(\ms_cnt[6] ),
    .X(_0914_));
 sky130_fd_sc_hd__and4_2 _2673_ (.A(\ms_cnt[5] ),
    .B(\ms_cnt[4] ),
    .C(_0912_),
    .D(_0914_),
    .X(_0915_));
 sky130_fd_sc_hd__and4_2 _2674_ (.A(\ms_cnt[11] ),
    .B(\ms_cnt[10] ),
    .C(\ms_cnt[9] ),
    .D(\ms_cnt[8] ),
    .X(_0916_));
 sky130_fd_sc_hd__nand2_2 _2675_ (.A(_0915_),
    .B(_0916_),
    .Y(_0917_));
 sky130_fd_sc_hd__and4_2 _2676_ (.A(\ms_cnt[15] ),
    .B(\ms_cnt[14] ),
    .C(\ms_cnt[13] ),
    .D(\ms_cnt[12] ),
    .X(_0918_));
 sky130_fd_sc_hd__and3_2 _2677_ (.A(_0915_),
    .B(_0916_),
    .C(_0918_),
    .X(_0919_));
 sky130_fd_sc_hd__and4_2 _2678_ (.A(\ms_cnt[16] ),
    .B(_0915_),
    .C(_0916_),
    .D(_0918_),
    .X(_0920_));
 sky130_fd_sc_hd__nand2_2 _2679_ (.A(\ms_cnt[17] ),
    .B(_0920_),
    .Y(_0921_));
 sky130_fd_sc_hd__and4_2 _2680_ (.A(\ms_cnt[19] ),
    .B(\ms_cnt[18] ),
    .C(\ms_cnt[17] ),
    .D(_0920_),
    .X(_0922_));
 sky130_fd_sc_hd__and2_2 _2681_ (.A(\ms_cnt[21] ),
    .B(\ms_cnt[20] ),
    .X(_0923_));
 sky130_fd_sc_hd__and2_2 _2682_ (.A(_0922_),
    .B(_0923_),
    .X(_0924_));
 sky130_fd_sc_hd__and4_2 _2683_ (.A(\ms_cnt[23] ),
    .B(\ms_cnt[22] ),
    .C(_0922_),
    .D(_0923_),
    .X(_0925_));
 sky130_fd_sc_hd__nand4_2 _2684_ (.A(\ms_cnt[23] ),
    .B(\ms_cnt[22] ),
    .C(_0922_),
    .D(_0923_),
    .Y(_0926_));
 sky130_fd_sc_hd__and4_2 _2685_ (.A(\ms_cnt[27] ),
    .B(\ms_cnt[26] ),
    .C(\ms_cnt[25] ),
    .D(\ms_cnt[24] ),
    .X(_0927_));
 sky130_fd_sc_hd__nand2_2 _2686_ (.A(_0925_),
    .B(_0927_),
    .Y(_0928_));
 sky130_fd_sc_hd__and4_2 _2687_ (.A(\ms_cnt[29] ),
    .B(\ms_cnt[28] ),
    .C(_0925_),
    .D(_0927_),
    .X(_0929_));
 sky130_fd_sc_hd__nand2_2 _2688_ (.A(\ms_cnt[30] ),
    .B(_0929_),
    .Y(_0930_));
 sky130_fd_sc_hd__and3b_2 _2689_ (.A_N(\ms_cnt[31] ),
    .B(_0929_),
    .C(\ms_cnt[30] ),
    .X(_0931_));
 sky130_fd_sc_hd__a21oi_2 _2690_ (.A1(\ms_cnt[31] ),
    .A2(_0930_),
    .B1(_0931_),
    .Y(_0932_));
 sky130_fd_sc_hd__inv_2 _2691_ (.A(_0932_),
    .Y(_0933_));
 sky130_fd_sc_hd__or2_2 _2692_ (.A(\r_sample_period[31] ),
    .B(_0932_),
    .X(_0934_));
 sky130_fd_sc_hd__or2_2 _2693_ (.A(\ms_cnt[30] ),
    .B(_0929_),
    .X(_0935_));
 sky130_fd_sc_hd__nand2_2 _2694_ (.A(_0930_),
    .B(_0935_),
    .Y(_0936_));
 sky130_fd_sc_hd__inv_2 _2695_ (.A(_0936_),
    .Y(_0937_));
 sky130_fd_sc_hd__nor2_2 _2696_ (.A(\r_sample_period[30] ),
    .B(_0936_),
    .Y(_0938_));
 sky130_fd_sc_hd__a31o_2 _2697_ (.A1(\ms_cnt[28] ),
    .A2(_0925_),
    .A3(_0927_),
    .B1(\ms_cnt[29] ),
    .X(_0939_));
 sky130_fd_sc_hd__nand2b_2 _2698_ (.A_N(_0929_),
    .B(_0939_),
    .Y(_0940_));
 sky130_fd_sc_hd__inv_2 _2699_ (.A(_0940_),
    .Y(_0941_));
 sky130_fd_sc_hd__xor2_2 _2700_ (.A(\ms_cnt[28] ),
    .B(_0928_),
    .X(_0942_));
 sky130_fd_sc_hd__inv_2 _2701_ (.A(_0942_),
    .Y(_0943_));
 sky130_fd_sc_hd__o22a_2 _2702_ (.A1(\r_sample_period[29] ),
    .A2(_0940_),
    .B1(_0942_),
    .B2(\r_sample_period[28] ),
    .X(_0944_));
 sky130_fd_sc_hd__a21oi_2 _2703_ (.A1(\r_sample_period[29] ),
    .A2(_0940_),
    .B1(_0944_),
    .Y(_0945_));
 sky130_fd_sc_hd__nor2_2 _2704_ (.A(_0938_),
    .B(_0945_),
    .Y(_0946_));
 sky130_fd_sc_hd__and2_2 _2705_ (.A(\r_sample_period[30] ),
    .B(_0936_),
    .X(_0947_));
 sky130_fd_sc_hd__nand2_2 _2706_ (.A(\r_sample_period[31] ),
    .B(_0932_),
    .Y(_0948_));
 sky130_fd_sc_hd__or3b_2 _2707_ (.A(_0946_),
    .B(_0947_),
    .C_N(_0948_),
    .X(_0949_));
 sky130_fd_sc_hd__a221o_2 _2708_ (.A1(\r_sample_period[29] ),
    .A2(_0940_),
    .B1(_0942_),
    .B2(\r_sample_period[28] ),
    .C1(_0938_),
    .X(_0950_));
 sky130_fd_sc_hd__nand2b_2 _2709_ (.A_N(_0947_),
    .B(_0944_),
    .Y(_0951_));
 sky130_fd_sc_hd__and3_2 _2710_ (.A(\ms_cnt[25] ),
    .B(\ms_cnt[24] ),
    .C(_0925_),
    .X(_0952_));
 sky130_fd_sc_hd__xnor2_2 _2711_ (.A(\ms_cnt[26] ),
    .B(_0952_),
    .Y(_0953_));
 sky130_fd_sc_hd__inv_2 _2712_ (.A(_0953_),
    .Y(_0954_));
 sky130_fd_sc_hd__and2_2 _2713_ (.A(\r_sample_period[26] ),
    .B(_0953_),
    .X(_0955_));
 sky130_fd_sc_hd__a21o_2 _2714_ (.A1(\ms_cnt[26] ),
    .A2(_0952_),
    .B1(\ms_cnt[27] ),
    .X(_0956_));
 sky130_fd_sc_hd__nand2_2 _2715_ (.A(_0928_),
    .B(_0956_),
    .Y(_0957_));
 sky130_fd_sc_hd__and2_2 _2716_ (.A(\r_sample_period[27] ),
    .B(_0957_),
    .X(_0958_));
 sky130_fd_sc_hd__nor2_2 _2717_ (.A(\r_sample_period[26] ),
    .B(_0953_),
    .Y(_0959_));
 sky130_fd_sc_hd__nor2_2 _2718_ (.A(\r_sample_period[27] ),
    .B(_0957_),
    .Y(_0960_));
 sky130_fd_sc_hd__nor2_2 _2719_ (.A(_0959_),
    .B(_0960_),
    .Y(_0961_));
 sky130_fd_sc_hd__or4_2 _2720_ (.A(_0955_),
    .B(_0958_),
    .C(_0959_),
    .D(_0960_),
    .X(_0962_));
 sky130_fd_sc_hd__a21oi_2 _2721_ (.A1(\ms_cnt[24] ),
    .A2(_0925_),
    .B1(\ms_cnt[25] ),
    .Y(_0963_));
 sky130_fd_sc_hd__or2_2 _2722_ (.A(_0952_),
    .B(_0963_),
    .X(_0964_));
 sky130_fd_sc_hd__inv_2 _2723_ (.A(_0964_),
    .Y(_0965_));
 sky130_fd_sc_hd__and2_2 _2724_ (.A(\r_sample_period[25] ),
    .B(_0964_),
    .X(_0966_));
 sky130_fd_sc_hd__xnor2_2 _2725_ (.A(\ms_cnt[24] ),
    .B(_0925_),
    .Y(_0967_));
 sky130_fd_sc_hd__inv_2 _2726_ (.A(_0967_),
    .Y(_0968_));
 sky130_fd_sc_hd__nor2_2 _2727_ (.A(\r_sample_period[25] ),
    .B(_0964_),
    .Y(_0969_));
 sky130_fd_sc_hd__o22a_2 _2728_ (.A1(\r_sample_period[25] ),
    .A2(_0964_),
    .B1(_0967_),
    .B2(\r_sample_period[24] ),
    .X(_0970_));
 sky130_fd_sc_hd__o32a_2 _2729_ (.A1(_0962_),
    .A2(_0966_),
    .A3(_0970_),
    .B1(_0961_),
    .B2(_0958_),
    .X(_0971_));
 sky130_fd_sc_hd__a31o_2 _2730_ (.A1(\ms_cnt[22] ),
    .A2(_0922_),
    .A3(_0923_),
    .B1(\ms_cnt[23] ),
    .X(_0972_));
 sky130_fd_sc_hd__nand2_2 _2731_ (.A(_0926_),
    .B(_0972_),
    .Y(_0973_));
 sky130_fd_sc_hd__xnor2_2 _2732_ (.A(\ms_cnt[22] ),
    .B(_0924_),
    .Y(_0974_));
 sky130_fd_sc_hd__inv_2 _2733_ (.A(_0974_),
    .Y(_0975_));
 sky130_fd_sc_hd__o22ai_2 _2734_ (.A1(\r_sample_period[23] ),
    .A2(_0973_),
    .B1(_0974_),
    .B2(\r_sample_period[22] ),
    .Y(_0976_));
 sky130_fd_sc_hd__a21oi_2 _2735_ (.A1(\ms_cnt[20] ),
    .A2(_0922_),
    .B1(\ms_cnt[21] ),
    .Y(_0977_));
 sky130_fd_sc_hd__or2_2 _2736_ (.A(_0924_),
    .B(_0977_),
    .X(_0978_));
 sky130_fd_sc_hd__inv_2 _2737_ (.A(_0978_),
    .Y(_0979_));
 sky130_fd_sc_hd__a22o_2 _2738_ (.A1(\r_sample_period[23] ),
    .A2(_0973_),
    .B1(_0978_),
    .B2(\r_sample_period[21] ),
    .X(_0980_));
 sky130_fd_sc_hd__xnor2_2 _2739_ (.A(\ms_cnt[20] ),
    .B(_0922_),
    .Y(_0981_));
 sky130_fd_sc_hd__inv_2 _2740_ (.A(_0981_),
    .Y(_0982_));
 sky130_fd_sc_hd__o22a_2 _2741_ (.A1(\r_sample_period[21] ),
    .A2(_0978_),
    .B1(_0981_),
    .B2(\r_sample_period[20] ),
    .X(_0983_));
 sky130_fd_sc_hd__inv_2 _2742_ (.A(_0983_),
    .Y(_0984_));
 sky130_fd_sc_hd__a31o_2 _2743_ (.A1(\ms_cnt[18] ),
    .A2(\ms_cnt[17] ),
    .A3(_0920_),
    .B1(\ms_cnt[19] ),
    .X(_0985_));
 sky130_fd_sc_hd__nand2b_2 _2744_ (.A_N(_0922_),
    .B(_0985_),
    .Y(_0986_));
 sky130_fd_sc_hd__inv_2 _2745_ (.A(_0986_),
    .Y(_0987_));
 sky130_fd_sc_hd__nor2_2 _2746_ (.A(\r_sample_period[19] ),
    .B(_0986_),
    .Y(_0988_));
 sky130_fd_sc_hd__and2_2 _2747_ (.A(\r_sample_period[19] ),
    .B(_0986_),
    .X(_0989_));
 sky130_fd_sc_hd__xor2_2 _2748_ (.A(\ms_cnt[18] ),
    .B(_0921_),
    .X(_0990_));
 sky130_fd_sc_hd__inv_2 _2749_ (.A(_0990_),
    .Y(_0991_));
 sky130_fd_sc_hd__nor2_2 _2750_ (.A(\r_sample_period[18] ),
    .B(_0990_),
    .Y(_0992_));
 sky130_fd_sc_hd__and2_2 _2751_ (.A(\r_sample_period[18] ),
    .B(_0990_),
    .X(_0993_));
 sky130_fd_sc_hd__or4_2 _2752_ (.A(_0988_),
    .B(_0989_),
    .C(_0992_),
    .D(_0993_),
    .X(_0994_));
 sky130_fd_sc_hd__or2_2 _2753_ (.A(\ms_cnt[17] ),
    .B(_0920_),
    .X(_0995_));
 sky130_fd_sc_hd__nand2_2 _2754_ (.A(_0921_),
    .B(_0995_),
    .Y(_0996_));
 sky130_fd_sc_hd__inv_2 _2755_ (.A(_0996_),
    .Y(_0997_));
 sky130_fd_sc_hd__nor2_2 _2756_ (.A(\ms_cnt[16] ),
    .B(_0919_),
    .Y(_0998_));
 sky130_fd_sc_hd__or2_2 _2757_ (.A(_0920_),
    .B(_0998_),
    .X(_0999_));
 sky130_fd_sc_hd__inv_2 _2758_ (.A(_0999_),
    .Y(_1000_));
 sky130_fd_sc_hd__o22a_2 _2759_ (.A1(\r_sample_period[17] ),
    .A2(_0996_),
    .B1(_0999_),
    .B2(\r_sample_period[16] ),
    .X(_1001_));
 sky130_fd_sc_hd__and2_2 _2760_ (.A(\r_sample_period[17] ),
    .B(_0996_),
    .X(_1002_));
 sky130_fd_sc_hd__o32a_2 _2761_ (.A1(_0994_),
    .A2(_1001_),
    .A3(_1002_),
    .B1(_0986_),
    .B2(\r_sample_period[19] ),
    .X(_1003_));
 sky130_fd_sc_hd__o31a_2 _2762_ (.A1(\r_sample_period[18] ),
    .A2(_0989_),
    .A3(_0990_),
    .B1(_1003_),
    .X(_1004_));
 sky130_fd_sc_hd__and4_2 _2763_ (.A(\ms_cnt[13] ),
    .B(\ms_cnt[12] ),
    .C(_0915_),
    .D(_0916_),
    .X(_1005_));
 sky130_fd_sc_hd__a21oi_2 _2764_ (.A1(\ms_cnt[14] ),
    .A2(_1005_),
    .B1(\ms_cnt[15] ),
    .Y(_1006_));
 sky130_fd_sc_hd__or2_2 _2765_ (.A(_0919_),
    .B(_1006_),
    .X(_1007_));
 sky130_fd_sc_hd__inv_2 _2766_ (.A(_1007_),
    .Y(_1008_));
 sky130_fd_sc_hd__or2_2 _2767_ (.A(\r_sample_period[15] ),
    .B(_1007_),
    .X(_1009_));
 sky130_fd_sc_hd__xnor2_2 _2768_ (.A(\ms_cnt[14] ),
    .B(_1005_),
    .Y(_1010_));
 sky130_fd_sc_hd__inv_2 _2769_ (.A(_1010_),
    .Y(_1011_));
 sky130_fd_sc_hd__or2_2 _2770_ (.A(\r_sample_period[14] ),
    .B(_1010_),
    .X(_1012_));
 sky130_fd_sc_hd__a31o_2 _2771_ (.A1(\ms_cnt[12] ),
    .A2(_0915_),
    .A3(_0916_),
    .B1(\ms_cnt[13] ),
    .X(_1013_));
 sky130_fd_sc_hd__nand2b_2 _2772_ (.A_N(_1005_),
    .B(_1013_),
    .Y(_1014_));
 sky130_fd_sc_hd__inv_2 _2773_ (.A(_1014_),
    .Y(_1015_));
 sky130_fd_sc_hd__xor2_2 _2774_ (.A(\ms_cnt[12] ),
    .B(_0917_),
    .X(_1016_));
 sky130_fd_sc_hd__inv_2 _2775_ (.A(_1016_),
    .Y(_1017_));
 sky130_fd_sc_hd__o22ai_2 _2776_ (.A1(\r_sample_period[13] ),
    .A2(_1014_),
    .B1(_1016_),
    .B2(\r_sample_period[12] ),
    .Y(_1018_));
 sky130_fd_sc_hd__and3_2 _2777_ (.A(\ms_cnt[9] ),
    .B(\ms_cnt[8] ),
    .C(_0915_),
    .X(_1019_));
 sky130_fd_sc_hd__a21o_2 _2778_ (.A1(\ms_cnt[10] ),
    .A2(_1019_),
    .B1(\ms_cnt[11] ),
    .X(_1020_));
 sky130_fd_sc_hd__nand2_2 _2779_ (.A(_0917_),
    .B(_1020_),
    .Y(_1021_));
 sky130_fd_sc_hd__or2_2 _2780_ (.A(\r_sample_period[11] ),
    .B(_1021_),
    .X(_1022_));
 sky130_fd_sc_hd__xnor2_2 _2781_ (.A(\ms_cnt[10] ),
    .B(_1019_),
    .Y(_1023_));
 sky130_fd_sc_hd__inv_2 _2782_ (.A(_1023_),
    .Y(_1024_));
 sky130_fd_sc_hd__xnor2_2 _2783_ (.A(\ms_cnt[6] ),
    .B(_0913_),
    .Y(_1025_));
 sky130_fd_sc_hd__inv_2 _2784_ (.A(_1025_),
    .Y(_1026_));
 sky130_fd_sc_hd__a21oi_2 _2785_ (.A1(\ms_cnt[4] ),
    .A2(_0912_),
    .B1(\ms_cnt[5] ),
    .Y(_1027_));
 sky130_fd_sc_hd__or2_2 _2786_ (.A(_0913_),
    .B(_1027_),
    .X(_1028_));
 sky130_fd_sc_hd__inv_2 _2787_ (.A(_1028_),
    .Y(_1029_));
 sky130_fd_sc_hd__a22o_2 _2788_ (.A1(\r_sample_period[6] ),
    .A2(_1025_),
    .B1(_1028_),
    .B2(\r_sample_period[5] ),
    .X(_1030_));
 sky130_fd_sc_hd__xnor2_2 _2789_ (.A(\ms_cnt[4] ),
    .B(_0912_),
    .Y(_1031_));
 sky130_fd_sc_hd__inv_2 _2790_ (.A(_1031_),
    .Y(_1032_));
 sky130_fd_sc_hd__o22a_2 _2791_ (.A1(\r_sample_period[5] ),
    .A2(_1028_),
    .B1(_1031_),
    .B2(\r_sample_period[4] ),
    .X(_1033_));
 sky130_fd_sc_hd__or4_2 _2792_ (.A(\r_sample_period[4] ),
    .B(\r_sample_period[7] ),
    .C(\r_sample_period[6] ),
    .D(\r_sample_period[9] ),
    .X(_1034_));
 sky130_fd_sc_hd__or4_2 _2793_ (.A(\r_sample_period[1] ),
    .B(\r_sample_period[3] ),
    .C(\r_sample_period[2] ),
    .D(\r_sample_period[5] ),
    .X(_1035_));
 sky130_fd_sc_hd__nor2_2 _2794_ (.A(_1034_),
    .B(_1035_),
    .Y(_1036_));
 sky130_fd_sc_hd__or4_2 _2795_ (.A(\r_sample_period[8] ),
    .B(\r_sample_period[11] ),
    .C(\r_sample_period[10] ),
    .D(\r_sample_period[13] ),
    .X(_1037_));
 sky130_fd_sc_hd__or4_2 _2796_ (.A(\r_sample_period[12] ),
    .B(\r_sample_period[15] ),
    .C(\r_sample_period[14] ),
    .D(\r_sample_period[17] ),
    .X(_1038_));
 sky130_fd_sc_hd__nor2_2 _2797_ (.A(_1037_),
    .B(_1038_),
    .Y(_1039_));
 sky130_fd_sc_hd__or4_2 _2798_ (.A(\r_sample_period[20] ),
    .B(\r_sample_period[23] ),
    .C(\r_sample_period[22] ),
    .D(\r_sample_period[25] ),
    .X(_1040_));
 sky130_fd_sc_hd__or4_2 _2799_ (.A(\r_sample_period[16] ),
    .B(\r_sample_period[19] ),
    .C(\r_sample_period[18] ),
    .D(\r_sample_period[21] ),
    .X(_1041_));
 sky130_fd_sc_hd__nor2_2 _2800_ (.A(_1040_),
    .B(_1041_),
    .Y(_1042_));
 sky130_fd_sc_hd__or4_2 _2801_ (.A(\r_sample_period[24] ),
    .B(\r_sample_period[27] ),
    .C(\r_sample_period[26] ),
    .D(\r_sample_period[29] ),
    .X(_1043_));
 sky130_fd_sc_hd__nor4_2 _2802_ (.A(\r_sample_period[28] ),
    .B(\r_sample_period[31] ),
    .C(\r_sample_period[30] ),
    .D(_1043_),
    .Y(_1044_));
 sky130_fd_sc_hd__a41o_2 _2803_ (.A1(_1036_),
    .A2(_1039_),
    .A3(_1042_),
    .A4(_1044_),
    .B1(\r_sample_period[0] ),
    .X(_1045_));
 sky130_fd_sc_hd__o21a_2 _2804_ (.A1(\ms_cnt[1] ),
    .A2(\r_sample_period[1] ),
    .B1(\ms_cnt[0] ),
    .X(_1046_));
 sky130_fd_sc_hd__or2_2 _2805_ (.A(\ms_cnt[0] ),
    .B(\ms_cnt[1] ),
    .X(_1047_));
 sky130_fd_sc_hd__a21boi_2 _2806_ (.A1(_0911_),
    .A2(_1047_),
    .B1_N(\r_sample_period[1] ),
    .Y(_1048_));
 sky130_fd_sc_hd__xor2_2 _2807_ (.A(\ms_cnt[2] ),
    .B(_0911_),
    .X(_1049_));
 sky130_fd_sc_hd__inv_2 _2808_ (.A(_1049_),
    .Y(_1050_));
 sky130_fd_sc_hd__a221o_2 _2809_ (.A1(_1045_),
    .A2(_1046_),
    .B1(_1049_),
    .B2(\r_sample_period[2] ),
    .C1(_1048_),
    .X(_1051_));
 sky130_fd_sc_hd__a31o_2 _2810_ (.A1(\ms_cnt[2] ),
    .A2(\ms_cnt[0] ),
    .A3(\ms_cnt[1] ),
    .B1(\ms_cnt[3] ),
    .X(_1052_));
 sky130_fd_sc_hd__nand2b_2 _2811_ (.A_N(_0912_),
    .B(_1052_),
    .Y(_1053_));
 sky130_fd_sc_hd__inv_2 _2812_ (.A(_1053_),
    .Y(_1054_));
 sky130_fd_sc_hd__o22a_2 _2813_ (.A1(\r_sample_period[2] ),
    .A2(_1049_),
    .B1(_1053_),
    .B2(\r_sample_period[3] ),
    .X(_1055_));
 sky130_fd_sc_hd__a22o_2 _2814_ (.A1(\r_sample_period[4] ),
    .A2(_1031_),
    .B1(_1053_),
    .B2(\r_sample_period[3] ),
    .X(_1056_));
 sky130_fd_sc_hd__a21o_2 _2815_ (.A1(_1051_),
    .A2(_1055_),
    .B1(_1056_),
    .X(_1057_));
 sky130_fd_sc_hd__a21o_2 _2816_ (.A1(_1033_),
    .A2(_1057_),
    .B1(_1030_),
    .X(_1058_));
 sky130_fd_sc_hd__a21o_2 _2817_ (.A1(\ms_cnt[6] ),
    .A2(_0913_),
    .B1(\ms_cnt[7] ),
    .X(_1059_));
 sky130_fd_sc_hd__nand2b_2 _2818_ (.A_N(_0915_),
    .B(_1059_),
    .Y(_1060_));
 sky130_fd_sc_hd__inv_2 _2819_ (.A(_1060_),
    .Y(_1061_));
 sky130_fd_sc_hd__o22a_2 _2820_ (.A1(\r_sample_period[6] ),
    .A2(_1025_),
    .B1(_1060_),
    .B2(\r_sample_period[7] ),
    .X(_1062_));
 sky130_fd_sc_hd__xnor2_2 _2821_ (.A(\ms_cnt[8] ),
    .B(_0915_),
    .Y(_1063_));
 sky130_fd_sc_hd__inv_2 _2822_ (.A(_1063_),
    .Y(_1064_));
 sky130_fd_sc_hd__a21oi_2 _2823_ (.A1(\ms_cnt[8] ),
    .A2(_0915_),
    .B1(\ms_cnt[9] ),
    .Y(_1065_));
 sky130_fd_sc_hd__or2_2 _2824_ (.A(_1019_),
    .B(_1065_),
    .X(_1066_));
 sky130_fd_sc_hd__inv_2 _2825_ (.A(_1066_),
    .Y(_1067_));
 sky130_fd_sc_hd__and2_2 _2826_ (.A(\r_sample_period[9] ),
    .B(_1066_),
    .X(_1068_));
 sky130_fd_sc_hd__a221o_2 _2827_ (.A1(\r_sample_period[7] ),
    .A2(_1060_),
    .B1(_1063_),
    .B2(\r_sample_period[8] ),
    .C1(_1068_),
    .X(_1069_));
 sky130_fd_sc_hd__a21o_2 _2828_ (.A1(_1058_),
    .A2(_1062_),
    .B1(_1069_),
    .X(_1070_));
 sky130_fd_sc_hd__or3_2 _2829_ (.A(\r_sample_period[8] ),
    .B(_1063_),
    .C(_1068_),
    .X(_1071_));
 sky130_fd_sc_hd__o221a_2 _2830_ (.A1(\r_sample_period[10] ),
    .A2(_1023_),
    .B1(_1066_),
    .B2(\r_sample_period[9] ),
    .C1(_1071_),
    .X(_1072_));
 sky130_fd_sc_hd__a22o_2 _2831_ (.A1(\r_sample_period[10] ),
    .A2(_1023_),
    .B1(_1070_),
    .B2(_1072_),
    .X(_1073_));
 sky130_fd_sc_hd__and2_2 _2832_ (.A(\r_sample_period[13] ),
    .B(_1014_),
    .X(_1074_));
 sky130_fd_sc_hd__nand2_2 _2833_ (.A(\r_sample_period[14] ),
    .B(_1010_),
    .Y(_1075_));
 sky130_fd_sc_hd__a211o_2 _2834_ (.A1(\r_sample_period[12] ),
    .A2(_1016_),
    .B1(_1018_),
    .C1(_1074_),
    .X(_1076_));
 sky130_fd_sc_hd__a21o_2 _2835_ (.A1(\r_sample_period[11] ),
    .A2(_1021_),
    .B1(_1076_),
    .X(_1077_));
 sky130_fd_sc_hd__nand2_2 _2836_ (.A(\r_sample_period[15] ),
    .B(_1007_),
    .Y(_1078_));
 sky130_fd_sc_hd__inv_2 _2837_ (.A(_1078_),
    .Y(_1079_));
 sky130_fd_sc_hd__a21oi_2 _2838_ (.A1(\r_sample_period[16] ),
    .A2(_0999_),
    .B1(_1002_),
    .Y(_1080_));
 sky130_fd_sc_hd__nand2_2 _2839_ (.A(_1001_),
    .B(_1080_),
    .Y(_1081_));
 sky130_fd_sc_hd__xnor2_2 _2840_ (.A(\r_sample_period[24] ),
    .B(_0967_),
    .Y(_1082_));
 sky130_fd_sc_hd__or4_2 _2841_ (.A(_0962_),
    .B(_0966_),
    .C(_0969_),
    .D(_1082_),
    .X(_1083_));
 sky130_fd_sc_hd__or4bb_2 _2842_ (.A(_0950_),
    .B(_0951_),
    .C_N(_0934_),
    .D_N(_0948_),
    .X(_1084_));
 sky130_fd_sc_hd__a211o_2 _2843_ (.A1(\r_sample_period[22] ),
    .A2(_0974_),
    .B1(_0976_),
    .C1(_0980_),
    .X(_1085_));
 sky130_fd_sc_hd__or2_2 _2844_ (.A(_0983_),
    .B(_1085_),
    .X(_1086_));
 sky130_fd_sc_hd__a21bo_2 _2845_ (.A1(\r_sample_period[23] ),
    .A2(_0973_),
    .B1_N(_0976_),
    .X(_1087_));
 sky130_fd_sc_hd__a211o_2 _2846_ (.A1(\r_sample_period[20] ),
    .A2(_0981_),
    .B1(_0984_),
    .C1(_1085_),
    .X(_1088_));
 sky130_fd_sc_hd__o31a_2 _2847_ (.A1(\r_sample_period[14] ),
    .A2(_1010_),
    .A3(_1079_),
    .B1(_1009_),
    .X(_1089_));
 sky130_fd_sc_hd__nand4_2 _2848_ (.A(_1009_),
    .B(_1012_),
    .C(_1075_),
    .D(_1078_),
    .Y(_1090_));
 sky130_fd_sc_hd__a211o_2 _2849_ (.A1(_1022_),
    .A2(_1073_),
    .B1(_1077_),
    .C1(_1090_),
    .X(_1091_));
 sky130_fd_sc_hd__or3b_2 _2850_ (.A(_1090_),
    .B(_1074_),
    .C_N(_1018_),
    .X(_1092_));
 sky130_fd_sc_hd__a311o_2 _2851_ (.A1(_1089_),
    .A2(_1091_),
    .A3(_1092_),
    .B1(_1088_),
    .C1(_1081_),
    .X(_1093_));
 sky130_fd_sc_hd__o221a_2 _2852_ (.A1(_1004_),
    .A2(_1088_),
    .B1(_1093_),
    .B2(_0994_),
    .C1(_1087_),
    .X(_1094_));
 sky130_fd_sc_hd__a211o_2 _2853_ (.A1(_1086_),
    .A2(_1094_),
    .B1(_1083_),
    .C1(_1084_),
    .X(_1095_));
 sky130_fd_sc_hd__o211a_2 _2854_ (.A1(_0971_),
    .A2(_1084_),
    .B1(_0934_),
    .C1(_0949_),
    .X(_1096_));
 sky130_fd_sc_hd__nand2_2 _2855_ (.A(_1095_),
    .B(_1096_),
    .Y(_1097_));
 sky130_fd_sc_hd__nand3_2 _2856_ (.A(\ms_div[2] ),
    .B(\ms_div[1] ),
    .C(\ms_div[0] ),
    .Y(_1098_));
 sky130_fd_sc_hd__and4_2 _2857_ (.A(\ms_div[3] ),
    .B(\ms_div[2] ),
    .C(\ms_div[1] ),
    .D(\ms_div[0] ),
    .X(_1099_));
 sky130_fd_sc_hd__o31a_2 _2858_ (.A1(\ms_div[4] ),
    .A2(\ms_div[5] ),
    .A3(_1099_),
    .B1(\ms_div[6] ),
    .X(_1100_));
 sky130_fd_sc_hd__o211a_2 _2859_ (.A1(\ms_div[7] ),
    .A2(_1100_),
    .B1(\ms_div[9] ),
    .C1(\ms_div[8] ),
    .X(_1101_));
 sky130_fd_sc_hd__or4_2 _2860_ (.A(\ms_div[13] ),
    .B(\ms_div[12] ),
    .C(\ms_div[10] ),
    .D(\ms_div[11] ),
    .X(_1102_));
 sky130_fd_sc_hd__o211a_2 _2861_ (.A1(_1101_),
    .A2(_1102_),
    .B1(\ms_div[15] ),
    .C1(\ms_div[14] ),
    .X(_1103_));
 sky130_fd_sc_hd__and3_2 _2862_ (.A(\r_ctrl[3] ),
    .B(\r_ctrl[0] ),
    .C(_1103_),
    .X(_1104_));
 sky130_fd_sc_hd__a22o_2 _2863_ (.A1(\wr_data[2] ),
    .A2(_0814_),
    .B1(_1097_),
    .B2(_1104_),
    .X(_1105_));
 sky130_fd_sc_hd__nand2_2 _2864_ (.A(\r_ctrl[0] ),
    .B(_1105_),
    .Y(_1106_));
 sky130_fd_sc_hd__and2_2 _2865_ (.A(\qstate[0] ),
    .B(net105),
    .X(_1107_));
 sky130_fd_sc_hd__and3_2 _2866_ (.A(\r_ctrl[0] ),
    .B(_1105_),
    .C(_1107_),
    .X(_0004_));
 sky130_fd_sc_hd__a31o_2 _2867_ (.A1(_0726_),
    .A2(net933),
    .A3(net107),
    .B1(_0004_),
    .X(_0125_));
 sky130_fd_sc_hd__a211o_2 _2868_ (.A1(\qstate[0] ),
    .A2(_1106_),
    .B1(net110),
    .C1(net362),
    .X(_0124_));
 sky130_fd_sc_hd__a2bb2o_2 _2869_ (.A1_N(net197),
    .A2_N(\max_q[14] ),
    .B1(\max_q[15] ),
    .B2(_0729_),
    .X(_1108_));
 sky130_fd_sc_hd__nor2_2 _2870_ (.A(_0729_),
    .B(\max_q[15] ),
    .Y(_1109_));
 sky130_fd_sc_hd__a221o_2 _2871_ (.A1(net197),
    .A2(\max_q[14] ),
    .B1(\max_q[13] ),
    .B2(net196),
    .C1(_1109_),
    .X(_1110_));
 sky130_fd_sc_hd__or2_2 _2872_ (.A(_1108_),
    .B(_1110_),
    .X(_1111_));
 sky130_fd_sc_hd__o22a_2 _2873_ (.A1(net194),
    .A2(\max_q[11] ),
    .B1(\max_q[10] ),
    .B2(net193),
    .X(_1112_));
 sky130_fd_sc_hd__o221ai_2 _2874_ (.A1(net192),
    .A2(\max_q[9] ),
    .B1(\max_q[8] ),
    .B2(net191),
    .C1(_1112_),
    .Y(_1113_));
 sky130_fd_sc_hd__a22o_2 _2875_ (.A1(net195),
    .A2(\max_q[12] ),
    .B1(\max_q[11] ),
    .B2(net194),
    .X(_1114_));
 sky130_fd_sc_hd__a21o_2 _2876_ (.A1(net191),
    .A2(\max_q[8] ),
    .B1(_1114_),
    .X(_1115_));
 sky130_fd_sc_hd__a22o_2 _2877_ (.A1(net193),
    .A2(\max_q[10] ),
    .B1(\max_q[9] ),
    .B2(net192),
    .X(_1116_));
 sky130_fd_sc_hd__o22ai_2 _2878_ (.A1(net196),
    .A2(\max_q[13] ),
    .B1(\max_q[12] ),
    .B2(net195),
    .Y(_1117_));
 sky130_fd_sc_hd__or4_2 _2879_ (.A(_1113_),
    .B(_1115_),
    .C(_1116_),
    .D(_1117_),
    .X(_1118_));
 sky130_fd_sc_hd__nor2_2 _2880_ (.A(net190),
    .B(\max_q[7] ),
    .Y(_1119_));
 sky130_fd_sc_hd__a22o_2 _2881_ (.A1(net207),
    .A2(_0772_),
    .B1(_0773_),
    .B2(\ema_y[5] ),
    .X(_1120_));
 sky130_fd_sc_hd__o2bb2a_2 _2882_ (.A1_N(\max_q[4] ),
    .A2_N(net188),
    .B1(\ema_y[5] ),
    .B2(_0773_),
    .X(_1121_));
 sky130_fd_sc_hd__nor2_2 _2883_ (.A(_0745_),
    .B(\max_q[2] ),
    .Y(_1122_));
 sky130_fd_sc_hd__nor2_2 _2884_ (.A(_0744_),
    .B(\max_q[3] ),
    .Y(_1123_));
 sky130_fd_sc_hd__a21oi_2 _2885_ (.A1(_0745_),
    .A2(\max_q[2] ),
    .B1(_1123_),
    .Y(_1124_));
 sky130_fd_sc_hd__nand2_2 _2886_ (.A(_0744_),
    .B(\max_q[3] ),
    .Y(_1125_));
 sky130_fd_sc_hd__a21o_2 _2887_ (.A1(\ema_y[1] ),
    .A2(_0774_),
    .B1(_1122_),
    .X(_1126_));
 sky130_fd_sc_hd__o22a_2 _2888_ (.A1(\ema_y[0] ),
    .A2(_0769_),
    .B1(_0774_),
    .B2(\ema_y[1] ),
    .X(_1127_));
 sky130_fd_sc_hd__o221a_2 _2889_ (.A1(_1122_),
    .A2(_1124_),
    .B1(_1126_),
    .B2(_1127_),
    .C1(_1125_),
    .X(_1128_));
 sky130_fd_sc_hd__nor2_2 _2890_ (.A(net188),
    .B(\max_q[4] ),
    .Y(_1129_));
 sky130_fd_sc_hd__or3_2 _2891_ (.A(_1123_),
    .B(_1128_),
    .C(_1129_),
    .X(_1130_));
 sky130_fd_sc_hd__a21o_2 _2892_ (.A1(_1121_),
    .A2(_1130_),
    .B1(_1120_),
    .X(_1131_));
 sky130_fd_sc_hd__o221a_2 _2893_ (.A1(\ema_y[7] ),
    .A2(_0771_),
    .B1(_0772_),
    .B2(net207),
    .C1(_1131_),
    .X(_1132_));
 sky130_fd_sc_hd__o21bai_2 _2894_ (.A1(_1119_),
    .A2(_1132_),
    .B1_N(_1118_),
    .Y(_1133_));
 sky130_fd_sc_hd__a21oi_2 _2895_ (.A1(_1112_),
    .A2(_1116_),
    .B1(_1114_),
    .Y(_1134_));
 sky130_fd_sc_hd__a21oi_2 _2896_ (.A1(_1113_),
    .A2(_1134_),
    .B1(_1117_),
    .Y(_1135_));
 sky130_fd_sc_hd__a21o_2 _2897_ (.A1(_1133_),
    .A2(_1135_),
    .B1(_1111_),
    .X(_1136_));
 sky130_fd_sc_hd__o221a_2 _2898_ (.A1(net205),
    .A2(_0770_),
    .B1(\max_q[14] ),
    .B2(net197),
    .C1(_1136_),
    .X(_1137_));
 sky130_fd_sc_hd__a21oi_2 _2899_ (.A1(\ema_y[0] ),
    .A2(_0769_),
    .B1(_1129_),
    .Y(_1138_));
 sky130_fd_sc_hd__and3_2 _2900_ (.A(_1121_),
    .B(_1124_),
    .C(_1127_),
    .X(_1139_));
 sky130_fd_sc_hd__a221o_2 _2901_ (.A1(net190),
    .A2(\max_q[7] ),
    .B1(\max_q[6] ),
    .B2(_0740_),
    .C1(_1120_),
    .X(_1140_));
 sky130_fd_sc_hd__and4bb_2 _2902_ (.A_N(_1119_),
    .B_N(_1140_),
    .C(_1125_),
    .D(_1138_),
    .X(_1141_));
 sky130_fd_sc_hd__nand3b_2 _2903_ (.A_N(_1126_),
    .B(_1139_),
    .C(_1141_),
    .Y(_1142_));
 sky130_fd_sc_hd__or3_2 _2904_ (.A(_1111_),
    .B(_1118_),
    .C(_1142_),
    .X(_1143_));
 sky130_fd_sc_hd__or3b_2 _2905_ (.A(_1109_),
    .B(_1137_),
    .C_N(_1143_),
    .X(_1144_));
 sky130_fd_sc_hd__nand2_2 _2906_ (.A(have_stats),
    .B(_1144_),
    .Y(_1145_));
 sky130_fd_sc_hd__nand2_2 _2907_ (.A(alarm_valid),
    .B(net27),
    .Y(_1146_));
 sky130_fd_sc_hd__and2_2 _2908_ (.A(\wr_data[8] ),
    .B(_0814_),
    .X(_1147_));
 sky130_fd_sc_hd__nand2_2 _2909_ (.A(\wr_data[8] ),
    .B(_0814_),
    .Y(_1148_));
 sky130_fd_sc_hd__nand2_2 _2910_ (.A(\max_q[0] ),
    .B(net97),
    .Y(_1149_));
 sky130_fd_sc_hd__mux2_1 _2911_ (.A0(_0747_),
    .A1(_1149_),
    .S(_1146_),
    .X(_1150_));
 sky130_fd_sc_hd__nor2_2 _2912_ (.A(net112),
    .B(_1150_),
    .Y(_0005_));
 sky130_fd_sc_hd__nand2_2 _2913_ (.A(have_stats),
    .B(_1147_),
    .Y(_1151_));
 sky130_fd_sc_hd__nor2_2 _2914_ (.A(net27),
    .B(net97),
    .Y(_1152_));
 sky130_fd_sc_hd__or2_2 _2915_ (.A(net27),
    .B(net97),
    .X(_1153_));
 sky130_fd_sc_hd__nor2_2 _2916_ (.A(_0746_),
    .B(net78),
    .Y(_1154_));
 sky130_fd_sc_hd__nor2_2 _2917_ (.A(net76),
    .B(net27),
    .Y(_1155_));
 sky130_fd_sc_hd__o22a_2 _2918_ (.A1(\max_q[1] ),
    .A2(net28),
    .B1(_1154_),
    .B2(net21),
    .X(_1156_));
 sky130_fd_sc_hd__nor2_2 _2919_ (.A(alarm_valid),
    .B(net112),
    .Y(_1157_));
 sky130_fd_sc_hd__and3_2 _2920_ (.A(net187),
    .B(net106),
    .C(net97),
    .X(_1158_));
 sky130_fd_sc_hd__a22o_2 _2921_ (.A1(_1153_),
    .A2(_1156_),
    .B1(net71),
    .B2(net736),
    .X(_0012_));
 sky130_fd_sc_hd__nor2_2 _2922_ (.A(_0745_),
    .B(net78),
    .Y(_1159_));
 sky130_fd_sc_hd__o22a_2 _2923_ (.A1(\max_q[2] ),
    .A2(net28),
    .B1(net21),
    .B2(_1159_),
    .X(_1160_));
 sky130_fd_sc_hd__a22o_2 _2924_ (.A1(net870),
    .A2(net71),
    .B1(_1160_),
    .B2(_1153_),
    .X(_0013_));
 sky130_fd_sc_hd__nor2_2 _2925_ (.A(_0744_),
    .B(net78),
    .Y(_1161_));
 sky130_fd_sc_hd__o22a_2 _2926_ (.A1(\max_q[3] ),
    .A2(net28),
    .B1(net21),
    .B2(_1161_),
    .X(_1162_));
 sky130_fd_sc_hd__a21oi_2 _2927_ (.A1(net859),
    .A2(net71),
    .B1(_1162_),
    .Y(_1163_));
 sky130_fd_sc_hd__nor2_2 _2928_ (.A(net22),
    .B(_1163_),
    .Y(_0014_));
 sky130_fd_sc_hd__nor2_2 _2929_ (.A(net188),
    .B(net78),
    .Y(_1164_));
 sky130_fd_sc_hd__o22a_2 _2930_ (.A1(\max_q[4] ),
    .A2(net28),
    .B1(_1155_),
    .B2(_1164_),
    .X(_1165_));
 sky130_fd_sc_hd__a22o_2 _2931_ (.A1(net815),
    .A2(net71),
    .B1(_1165_),
    .B2(_1153_),
    .X(_0015_));
 sky130_fd_sc_hd__nor2_2 _2932_ (.A(net189),
    .B(net78),
    .Y(_1166_));
 sky130_fd_sc_hd__o22a_2 _2933_ (.A1(\max_q[5] ),
    .A2(net28),
    .B1(_1155_),
    .B2(_1166_),
    .X(_1167_));
 sky130_fd_sc_hd__a22o_2 _2934_ (.A1(net765),
    .A2(net69),
    .B1(_1167_),
    .B2(_1153_),
    .X(_0016_));
 sky130_fd_sc_hd__nor2_2 _2935_ (.A(_0740_),
    .B(net78),
    .Y(_1168_));
 sky130_fd_sc_hd__o22a_2 _2936_ (.A1(\max_q[6] ),
    .A2(net28),
    .B1(_1155_),
    .B2(_1168_),
    .X(_1169_));
 sky130_fd_sc_hd__a21oi_2 _2937_ (.A1(net812),
    .A2(net69),
    .B1(_1169_),
    .Y(_1170_));
 sky130_fd_sc_hd__nor2_2 _2938_ (.A(net22),
    .B(_1170_),
    .Y(_0017_));
 sky130_fd_sc_hd__nor2_2 _2939_ (.A(net190),
    .B(net78),
    .Y(_1171_));
 sky130_fd_sc_hd__o22a_2 _2940_ (.A1(\max_q[7] ),
    .A2(net28),
    .B1(_1155_),
    .B2(_1171_),
    .X(_1172_));
 sky130_fd_sc_hd__a21oi_2 _2941_ (.A1(net931),
    .A2(net70),
    .B1(_1172_),
    .Y(_1173_));
 sky130_fd_sc_hd__nor2_2 _2942_ (.A(net22),
    .B(_1173_),
    .Y(_0018_));
 sky130_fd_sc_hd__nor2_2 _2943_ (.A(net191),
    .B(net76),
    .Y(_1174_));
 sky130_fd_sc_hd__o22a_2 _2944_ (.A1(\max_q[8] ),
    .A2(net27),
    .B1(net21),
    .B2(_1174_),
    .X(_1175_));
 sky130_fd_sc_hd__a22o_2 _2945_ (.A1(net835),
    .A2(net68),
    .B1(_1175_),
    .B2(_1153_),
    .X(_0019_));
 sky130_fd_sc_hd__nor2_2 _2946_ (.A(net192),
    .B(net77),
    .Y(_1176_));
 sky130_fd_sc_hd__o22a_2 _2947_ (.A1(\max_q[9] ),
    .A2(net28),
    .B1(net21),
    .B2(_1176_),
    .X(_1177_));
 sky130_fd_sc_hd__a21oi_2 _2948_ (.A1(net864),
    .A2(net68),
    .B1(_1177_),
    .Y(_1178_));
 sky130_fd_sc_hd__nor2_2 _2949_ (.A(net22),
    .B(_1178_),
    .Y(_0020_));
 sky130_fd_sc_hd__nor2_2 _2950_ (.A(net193),
    .B(net77),
    .Y(_1179_));
 sky130_fd_sc_hd__o22a_2 _2951_ (.A1(\max_q[10] ),
    .A2(net28),
    .B1(net21),
    .B2(_1179_),
    .X(_1180_));
 sky130_fd_sc_hd__a21oi_2 _2952_ (.A1(net813),
    .A2(net68),
    .B1(_1180_),
    .Y(_1181_));
 sky130_fd_sc_hd__nor2_2 _2953_ (.A(net22),
    .B(_1181_),
    .Y(_0006_));
 sky130_fd_sc_hd__nor2_2 _2954_ (.A(net194),
    .B(net76),
    .Y(_1182_));
 sky130_fd_sc_hd__o22a_2 _2955_ (.A1(\max_q[11] ),
    .A2(net27),
    .B1(net21),
    .B2(_1182_),
    .X(_1183_));
 sky130_fd_sc_hd__a22o_2 _2956_ (.A1(net786),
    .A2(net65),
    .B1(_1183_),
    .B2(_1153_),
    .X(_0007_));
 sky130_fd_sc_hd__nor2_2 _2957_ (.A(net195),
    .B(net76),
    .Y(_1184_));
 sky130_fd_sc_hd__o22a_2 _2958_ (.A1(\max_q[12] ),
    .A2(net27),
    .B1(net21),
    .B2(_1184_),
    .X(_1185_));
 sky130_fd_sc_hd__a22o_2 _2959_ (.A1(net845),
    .A2(net67),
    .B1(_1185_),
    .B2(_1153_),
    .X(_0008_));
 sky130_fd_sc_hd__nor2_2 _2960_ (.A(net196),
    .B(net76),
    .Y(_1186_));
 sky130_fd_sc_hd__o22a_2 _2961_ (.A1(\max_q[13] ),
    .A2(net27),
    .B1(net21),
    .B2(_1186_),
    .X(_1187_));
 sky130_fd_sc_hd__a21oi_2 _2962_ (.A1(net851),
    .A2(net67),
    .B1(_1187_),
    .Y(_1188_));
 sky130_fd_sc_hd__nor2_2 _2963_ (.A(_1152_),
    .B(_1188_),
    .Y(_0009_));
 sky130_fd_sc_hd__nor2_2 _2964_ (.A(net197),
    .B(net76),
    .Y(_1189_));
 sky130_fd_sc_hd__o22a_2 _2965_ (.A1(\max_q[14] ),
    .A2(net27),
    .B1(net21),
    .B2(_1189_),
    .X(_1190_));
 sky130_fd_sc_hd__a21oi_2 _2966_ (.A1(net854),
    .A2(net67),
    .B1(_1190_),
    .Y(_1191_));
 sky130_fd_sc_hd__nor2_2 _2967_ (.A(_1152_),
    .B(_1191_),
    .Y(_0010_));
 sky130_fd_sc_hd__nand2_2 _2968_ (.A(_0770_),
    .B(have_stats),
    .Y(_1192_));
 sky130_fd_sc_hd__a21o_2 _2969_ (.A1(\max_q[15] ),
    .A2(net97),
    .B1(net27),
    .X(_1193_));
 sky130_fd_sc_hd__a32o_2 _2970_ (.A1(\ema_y[15] ),
    .A2(net80),
    .A3(_1193_),
    .B1(net65),
    .B2(net849),
    .X(_0011_));
 sky130_fd_sc_hd__nor2_2 _2971_ (.A(net197),
    .B(\min_q[14] ),
    .Y(_1194_));
 sky130_fd_sc_hd__xor2_2 _2972_ (.A(\ema_y[15] ),
    .B(\min_q[15] ),
    .X(_1195_));
 sky130_fd_sc_hd__o22ai_2 _2973_ (.A1(net196),
    .A2(\min_q[13] ),
    .B1(\min_q[12] ),
    .B2(net195),
    .Y(_1196_));
 sky130_fd_sc_hd__nand2_2 _2974_ (.A(net197),
    .B(\min_q[14] ),
    .Y(_1197_));
 sky130_fd_sc_hd__nand2_2 _2975_ (.A(net196),
    .B(\min_q[13] ),
    .Y(_1198_));
 sky130_fd_sc_hd__a311o_2 _2976_ (.A1(_1196_),
    .A2(_1197_),
    .A3(_1198_),
    .B1(_1195_),
    .C1(_1194_),
    .X(_1199_));
 sky130_fd_sc_hd__and2_2 _2977_ (.A(_0740_),
    .B(\min_q[6] ),
    .X(_1200_));
 sky130_fd_sc_hd__or2_2 _2978_ (.A(_0744_),
    .B(\min_q[3] ),
    .X(_1201_));
 sky130_fd_sc_hd__a22o_2 _2979_ (.A1(_0747_),
    .A2(\min_q[0] ),
    .B1(\min_q[1] ),
    .B2(_0746_),
    .X(_1202_));
 sky130_fd_sc_hd__o22a_2 _2980_ (.A1(_0745_),
    .A2(\min_q[2] ),
    .B1(\min_q[1] ),
    .B2(_0746_),
    .X(_1203_));
 sky130_fd_sc_hd__a22o_2 _2981_ (.A1(_0745_),
    .A2(\min_q[2] ),
    .B1(_1202_),
    .B2(_1203_),
    .X(_1204_));
 sky130_fd_sc_hd__a22o_2 _2982_ (.A1(net188),
    .A2(\min_q[4] ),
    .B1(\min_q[3] ),
    .B2(_0744_),
    .X(_1205_));
 sky130_fd_sc_hd__a21o_2 _2983_ (.A1(_1201_),
    .A2(_1204_),
    .B1(_1205_),
    .X(_1206_));
 sky130_fd_sc_hd__o22a_2 _2984_ (.A1(net189),
    .A2(\min_q[5] ),
    .B1(\min_q[4] ),
    .B2(net188),
    .X(_1207_));
 sky130_fd_sc_hd__a221o_2 _2985_ (.A1(net189),
    .A2(\min_q[5] ),
    .B1(_1206_),
    .B2(_1207_),
    .C1(_1200_),
    .X(_1208_));
 sky130_fd_sc_hd__o22a_2 _2986_ (.A1(net190),
    .A2(\min_q[7] ),
    .B1(\min_q[6] ),
    .B2(_0740_),
    .X(_1209_));
 sky130_fd_sc_hd__a22o_2 _2987_ (.A1(net191),
    .A2(\min_q[8] ),
    .B1(\min_q[7] ),
    .B2(net190),
    .X(_1210_));
 sky130_fd_sc_hd__a21o_2 _2988_ (.A1(_1208_),
    .A2(_1209_),
    .B1(_1210_),
    .X(_1211_));
 sky130_fd_sc_hd__o221a_2 _2989_ (.A1(net192),
    .A2(\min_q[9] ),
    .B1(\min_q[8] ),
    .B2(net191),
    .C1(_1211_),
    .X(_1212_));
 sky130_fd_sc_hd__a221o_2 _2990_ (.A1(net193),
    .A2(\min_q[10] ),
    .B1(\min_q[9] ),
    .B2(net192),
    .C1(_1212_),
    .X(_1213_));
 sky130_fd_sc_hd__o221a_2 _2991_ (.A1(net194),
    .A2(\min_q[11] ),
    .B1(\min_q[10] ),
    .B2(net193),
    .C1(_1213_),
    .X(_1214_));
 sky130_fd_sc_hd__a221o_2 _2992_ (.A1(net195),
    .A2(\min_q[12] ),
    .B1(\min_q[11] ),
    .B2(net194),
    .C1(_1196_),
    .X(_1215_));
 sky130_fd_sc_hd__and4bb_2 _2993_ (.A_N(_1215_),
    .B_N(_1214_),
    .C(_1198_),
    .D(_1197_),
    .X(_1216_));
 sky130_fd_sc_hd__o22a_2 _2994_ (.A1(_0729_),
    .A2(\min_q[15] ),
    .B1(_1199_),
    .B2(_1216_),
    .X(_1217_));
 sky130_fd_sc_hd__nand2_2 _2995_ (.A(have_stats),
    .B(_1217_),
    .Y(_1218_));
 sky130_fd_sc_hd__o21a_2 _2996_ (.A1(\ema_y[0] ),
    .A2(have_stats),
    .B1(net80),
    .X(_1219_));
 sky130_fd_sc_hd__o221ai_2 _2997_ (.A1(\ema_y[0] ),
    .A2(_1217_),
    .B1(net25),
    .B2(\min_q[0] ),
    .C1(_1219_),
    .Y(_1220_));
 sky130_fd_sc_hd__nor2_2 _2998_ (.A(net97),
    .B(net23),
    .Y(_1221_));
 sky130_fd_sc_hd__a2bb2o_2 _2999_ (.A1_N(_1220_),
    .A2_N(net19),
    .B1(net903),
    .B2(net69),
    .X(_0021_));
 sky130_fd_sc_hd__nor2_2 _3000_ (.A(\min_q[1] ),
    .B(net25),
    .Y(_1222_));
 sky130_fd_sc_hd__a211o_2 _3001_ (.A1(_0746_),
    .A2(net25),
    .B1(_1222_),
    .C1(net78),
    .X(_1223_));
 sky130_fd_sc_hd__nand2_2 _3002_ (.A(\min_q[1] ),
    .B(net71),
    .Y(_1224_));
 sky130_fd_sc_hd__a21oi_2 _3003_ (.A1(_1223_),
    .A2(_1224_),
    .B1(net19),
    .Y(_0028_));
 sky130_fd_sc_hd__nor2_2 _3004_ (.A(\min_q[2] ),
    .B(net25),
    .Y(_1225_));
 sky130_fd_sc_hd__a211o_2 _3005_ (.A1(_0745_),
    .A2(net25),
    .B1(_1225_),
    .C1(net79),
    .X(_1226_));
 sky130_fd_sc_hd__nand2_2 _3006_ (.A(\min_q[2] ),
    .B(net71),
    .Y(_1227_));
 sky130_fd_sc_hd__a21oi_2 _3007_ (.A1(_1226_),
    .A2(_1227_),
    .B1(net19),
    .Y(_0029_));
 sky130_fd_sc_hd__nor2_2 _3008_ (.A(\min_q[3] ),
    .B(net25),
    .Y(_1228_));
 sky130_fd_sc_hd__a211o_2 _3009_ (.A1(_0744_),
    .A2(net26),
    .B1(_1228_),
    .C1(net79),
    .X(_1229_));
 sky130_fd_sc_hd__a2bb2o_2 _3010_ (.A1_N(net20),
    .A2_N(_1229_),
    .B1(net883),
    .B2(net72),
    .X(_0030_));
 sky130_fd_sc_hd__nor2_2 _3011_ (.A(\min_q[4] ),
    .B(net26),
    .Y(_1230_));
 sky130_fd_sc_hd__a211o_2 _3012_ (.A1(net188),
    .A2(net26),
    .B1(_1230_),
    .C1(net79),
    .X(_1231_));
 sky130_fd_sc_hd__a2bb2o_2 _3013_ (.A1_N(net20),
    .A2_N(_1231_),
    .B1(net898),
    .B2(net72),
    .X(_0031_));
 sky130_fd_sc_hd__nor2_2 _3014_ (.A(\min_q[5] ),
    .B(net26),
    .Y(_1232_));
 sky130_fd_sc_hd__a211o_2 _3015_ (.A1(net189),
    .A2(net26),
    .B1(_1232_),
    .C1(net79),
    .X(_1233_));
 sky130_fd_sc_hd__a2bb2o_2 _3016_ (.A1_N(net20),
    .A2_N(_1233_),
    .B1(net896),
    .B2(net69),
    .X(_0032_));
 sky130_fd_sc_hd__nor2_2 _3017_ (.A(\min_q[6] ),
    .B(net25),
    .Y(_1234_));
 sky130_fd_sc_hd__a211o_2 _3018_ (.A1(_0740_),
    .A2(net25),
    .B1(_1234_),
    .C1(net78),
    .X(_1235_));
 sky130_fd_sc_hd__a2bb2o_2 _3019_ (.A1_N(net20),
    .A2_N(_1235_),
    .B1(net877),
    .B2(net69),
    .X(_0033_));
 sky130_fd_sc_hd__nor2_2 _3020_ (.A(\min_q[7] ),
    .B(net25),
    .Y(_1236_));
 sky130_fd_sc_hd__a211o_2 _3021_ (.A1(net190),
    .A2(net25),
    .B1(_1236_),
    .C1(net78),
    .X(_1237_));
 sky130_fd_sc_hd__a2bb2o_2 _3022_ (.A1_N(net20),
    .A2_N(_1237_),
    .B1(net878),
    .B2(net69),
    .X(_0034_));
 sky130_fd_sc_hd__nor2_2 _3023_ (.A(\min_q[8] ),
    .B(net24),
    .Y(_1238_));
 sky130_fd_sc_hd__a211o_2 _3024_ (.A1(net191),
    .A2(net24),
    .B1(_1238_),
    .C1(net77),
    .X(_1239_));
 sky130_fd_sc_hd__a2bb2o_2 _3025_ (.A1_N(net19),
    .A2_N(_1239_),
    .B1(net904),
    .B2(net68),
    .X(_0035_));
 sky130_fd_sc_hd__nor2_2 _3026_ (.A(\min_q[9] ),
    .B(net24),
    .Y(_1240_));
 sky130_fd_sc_hd__a211o_2 _3027_ (.A1(net192),
    .A2(net24),
    .B1(_1240_),
    .C1(net77),
    .X(_1241_));
 sky130_fd_sc_hd__a2bb2o_2 _3028_ (.A1_N(net19),
    .A2_N(_1241_),
    .B1(net885),
    .B2(net68),
    .X(_0036_));
 sky130_fd_sc_hd__nor2_2 _3029_ (.A(\min_q[10] ),
    .B(net24),
    .Y(_1242_));
 sky130_fd_sc_hd__a211o_2 _3030_ (.A1(net193),
    .A2(net24),
    .B1(_1242_),
    .C1(net77),
    .X(_1243_));
 sky130_fd_sc_hd__a2bb2o_2 _3031_ (.A1_N(net19),
    .A2_N(_1243_),
    .B1(net887),
    .B2(net68),
    .X(_0022_));
 sky130_fd_sc_hd__nor2_2 _3032_ (.A(\min_q[11] ),
    .B(net23),
    .Y(_1244_));
 sky130_fd_sc_hd__a211o_2 _3033_ (.A1(net194),
    .A2(net23),
    .B1(_1244_),
    .C1(net76),
    .X(_1245_));
 sky130_fd_sc_hd__nand2_2 _3034_ (.A(\min_q[11] ),
    .B(net65),
    .Y(_1246_));
 sky130_fd_sc_hd__a21oi_2 _3035_ (.A1(_1245_),
    .A2(_1246_),
    .B1(net19),
    .Y(_0023_));
 sky130_fd_sc_hd__nor2_2 _3036_ (.A(\min_q[12] ),
    .B(net23),
    .Y(_1247_));
 sky130_fd_sc_hd__a211o_2 _3037_ (.A1(_0733_),
    .A2(net24),
    .B1(_1247_),
    .C1(net76),
    .X(_1248_));
 sky130_fd_sc_hd__a2bb2o_2 _3038_ (.A1_N(net19),
    .A2_N(_1248_),
    .B1(net940),
    .B2(net65),
    .X(_0024_));
 sky130_fd_sc_hd__nor2_2 _3039_ (.A(\min_q[13] ),
    .B(net23),
    .Y(_1249_));
 sky130_fd_sc_hd__a211o_2 _3040_ (.A1(net196),
    .A2(net23),
    .B1(_1249_),
    .C1(net76),
    .X(_1250_));
 sky130_fd_sc_hd__a2bb2o_2 _3041_ (.A1_N(net19),
    .A2_N(_1250_),
    .B1(\min_q[13] ),
    .B2(net65),
    .X(_0025_));
 sky130_fd_sc_hd__nor2_2 _3042_ (.A(\min_q[14] ),
    .B(net23),
    .Y(_1251_));
 sky130_fd_sc_hd__a211o_2 _3043_ (.A1(_0730_),
    .A2(net23),
    .B1(_1251_),
    .C1(net76),
    .X(_1252_));
 sky130_fd_sc_hd__a2bb2o_2 _3044_ (.A1_N(net19),
    .A2_N(_1252_),
    .B1(\min_q[14] ),
    .B2(net65),
    .X(_0026_));
 sky130_fd_sc_hd__a22oi_2 _3045_ (.A1(\min_q[15] ),
    .A2(net97),
    .B1(net23),
    .B2(alarm_valid),
    .Y(_1253_));
 sky130_fd_sc_hd__a311oi_2 _3046_ (.A1(_0729_),
    .A2(alarm_valid),
    .A3(net23),
    .B1(_1253_),
    .C1(net112),
    .Y(_0027_));
 sky130_fd_sc_hd__o211a_2 _3047_ (.A1(alarm_valid),
    .A2(have_stats),
    .B1(net106),
    .C1(_1151_),
    .X(_0003_));
 sky130_fd_sc_hd__and4b_2 _3048_ (.A_N(\wr_addr[2] ),
    .B(\wr_addr[3] ),
    .C(net185),
    .D(_0813_),
    .X(_1254_));
 sky130_fd_sc_hd__a21bo_2 _3049_ (.A1(\wr_data[5] ),
    .A2(_1254_),
    .B1_N(f_range),
    .X(_1255_));
 sky130_fd_sc_hd__a21oi_2 _3050_ (.A1(_0905_),
    .A2(_1255_),
    .B1(net110),
    .Y(_0001_));
 sky130_fd_sc_hd__a21bo_2 _3051_ (.A1(\wr_data[4] ),
    .A2(_1254_),
    .B1_N(f_timeout),
    .X(_1256_));
 sky130_fd_sc_hd__or3b_2 _3052_ (.A(i2c_err_nack),
    .B(_0822_),
    .C_N(i2c_err_timeout),
    .X(_1257_));
 sky130_fd_sc_hd__a21oi_2 _3053_ (.A1(_1256_),
    .A2(_1257_),
    .B1(net110),
    .Y(_0002_));
 sky130_fd_sc_hd__nand2_2 _3054_ (.A(\wr_data[3] ),
    .B(_1254_),
    .Y(_1258_));
 sky130_fd_sc_hd__a22o_2 _3055_ (.A1(i2c_err_nack),
    .A2(_0821_),
    .B1(_1258_),
    .B2(f_nack),
    .X(_1259_));
 sky130_fd_sc_hd__and2_2 _3056_ (.A(net108),
    .B(_1259_),
    .X(_0000_));
 sky130_fd_sc_hd__nor2_2 _3057_ (.A(\qstate[2] ),
    .B(\qstate[3] ),
    .Y(_1260_));
 sky130_fd_sc_hd__o21a_2 _3058_ (.A1(_0726_),
    .A2(_0823_),
    .B1(\qstate[3] ),
    .X(_1261_));
 sky130_fd_sc_hd__or3_2 _3059_ (.A(net104),
    .B(net179),
    .C(_1261_),
    .X(_1262_));
 sky130_fd_sc_hd__and2_2 _3060_ (.A(net96),
    .B(_1262_),
    .X(_1263_));
 sky130_fd_sc_hd__nand2_2 _3061_ (.A(net96),
    .B(_1262_),
    .Y(_1264_));
 sky130_fd_sc_hd__nand2_2 _3062_ (.A(\r_error_cnt[0] ),
    .B(_1264_),
    .Y(_1265_));
 sky130_fd_sc_hd__o211a_2 _3063_ (.A1(\r_error_cnt[0] ),
    .A2(net81),
    .B1(_1265_),
    .C1(net105),
    .X(_0053_));
 sky130_fd_sc_hd__nand2_2 _3064_ (.A(\r_error_cnt[0] ),
    .B(\r_error_cnt[1] ),
    .Y(_1266_));
 sky130_fd_sc_hd__a22o_2 _3065_ (.A1(\r_error_cnt[1] ),
    .A2(_1263_),
    .B1(_1266_),
    .B2(net81),
    .X(_1267_));
 sky130_fd_sc_hd__o211a_2 _3066_ (.A1(\r_error_cnt[0] ),
    .A2(\r_error_cnt[1] ),
    .B1(net109),
    .C1(_1267_),
    .X(_0064_));
 sky130_fd_sc_hd__a21oi_2 _3067_ (.A1(\r_error_cnt[0] ),
    .A2(\r_error_cnt[1] ),
    .B1(\r_error_cnt[2] ),
    .Y(_1268_));
 sky130_fd_sc_hd__and3_2 _3068_ (.A(\r_error_cnt[0] ),
    .B(\r_error_cnt[1] ),
    .C(\r_error_cnt[2] ),
    .X(_1269_));
 sky130_fd_sc_hd__nor2_2 _3069_ (.A(_1268_),
    .B(_1269_),
    .Y(_1270_));
 sky130_fd_sc_hd__a32o_2 _3070_ (.A1(net910),
    .A2(net109),
    .A3(_1263_),
    .B1(_1270_),
    .B2(_0908_),
    .X(_0075_));
 sky130_fd_sc_hd__and4_2 _3071_ (.A(\r_error_cnt[0] ),
    .B(\r_error_cnt[1] ),
    .C(\r_error_cnt[2] ),
    .D(\r_error_cnt[3] ),
    .X(_1271_));
 sky130_fd_sc_hd__a2bb2o_2 _3072_ (.A1_N(net83),
    .A2_N(_1271_),
    .B1(_1263_),
    .B2(\r_error_cnt[3] ),
    .X(_1272_));
 sky130_fd_sc_hd__o211a_2 _3073_ (.A1(net902),
    .A2(_1269_),
    .B1(_1272_),
    .C1(net109),
    .X(_0078_));
 sky130_fd_sc_hd__nand2_2 _3074_ (.A(\r_error_cnt[4] ),
    .B(_1271_),
    .Y(_1273_));
 sky130_fd_sc_hd__a22o_2 _3075_ (.A1(\r_error_cnt[4] ),
    .A2(_1263_),
    .B1(_1273_),
    .B2(net82),
    .X(_1274_));
 sky130_fd_sc_hd__o211a_2 _3076_ (.A1(\r_error_cnt[4] ),
    .A2(_1271_),
    .B1(_1274_),
    .C1(net108),
    .X(_0079_));
 sky130_fd_sc_hd__nor2_2 _3077_ (.A(_0775_),
    .B(_1273_),
    .Y(_1275_));
 sky130_fd_sc_hd__o22a_2 _3078_ (.A1(_0775_),
    .A2(_1264_),
    .B1(_1275_),
    .B2(net83),
    .X(_1276_));
 sky130_fd_sc_hd__a211oi_2 _3079_ (.A1(_0775_),
    .A2(_1273_),
    .B1(_1276_),
    .C1(net110),
    .Y(_0080_));
 sky130_fd_sc_hd__and4_2 _3080_ (.A(\r_error_cnt[4] ),
    .B(\r_error_cnt[5] ),
    .C(\r_error_cnt[6] ),
    .D(_1271_),
    .X(_1277_));
 sky130_fd_sc_hd__a2bb2o_2 _3081_ (.A1_N(net83),
    .A2_N(_1277_),
    .B1(_1263_),
    .B2(\r_error_cnt[6] ),
    .X(_1278_));
 sky130_fd_sc_hd__o211a_2 _3082_ (.A1(net915),
    .A2(_1275_),
    .B1(_1278_),
    .C1(net108),
    .X(_0081_));
 sky130_fd_sc_hd__nand2_2 _3083_ (.A(\r_error_cnt[7] ),
    .B(_1277_),
    .Y(_1279_));
 sky130_fd_sc_hd__a22o_2 _3084_ (.A1(\r_error_cnt[7] ),
    .A2(_1263_),
    .B1(_1279_),
    .B2(net81),
    .X(_1280_));
 sky130_fd_sc_hd__o211a_2 _3085_ (.A1(\r_error_cnt[7] ),
    .A2(_1277_),
    .B1(_1280_),
    .C1(net106),
    .X(_0082_));
 sky130_fd_sc_hd__and3_2 _3086_ (.A(\r_error_cnt[7] ),
    .B(\r_error_cnt[8] ),
    .C(_1277_),
    .X(_1281_));
 sky130_fd_sc_hd__o21ai_2 _3087_ (.A1(net83),
    .A2(_1281_),
    .B1(_1264_),
    .Y(_1282_));
 sky130_fd_sc_hd__a31o_2 _3088_ (.A1(\r_error_cnt[7] ),
    .A2(net81),
    .A3(_1277_),
    .B1(\r_error_cnt[8] ),
    .X(_1283_));
 sky130_fd_sc_hd__and3_2 _3089_ (.A(net105),
    .B(_1282_),
    .C(_1283_),
    .X(_0083_));
 sky130_fd_sc_hd__a21o_2 _3090_ (.A1(net81),
    .A2(_1281_),
    .B1(\r_error_cnt[9] ),
    .X(_1284_));
 sky130_fd_sc_hd__o211a_2 _3091_ (.A1(_0776_),
    .A2(_1282_),
    .B1(_1284_),
    .C1(net105),
    .X(_0084_));
 sky130_fd_sc_hd__and2_2 _3092_ (.A(\r_error_cnt[9] ),
    .B(\r_error_cnt[10] ),
    .X(_1285_));
 sky130_fd_sc_hd__and4_2 _3093_ (.A(\r_error_cnt[7] ),
    .B(\r_error_cnt[8] ),
    .C(_1277_),
    .D(_1285_),
    .X(_1286_));
 sky130_fd_sc_hd__o21ai_2 _3094_ (.A1(net83),
    .A2(_1286_),
    .B1(_1264_),
    .Y(_1287_));
 sky130_fd_sc_hd__a31o_2 _3095_ (.A1(\r_error_cnt[9] ),
    .A2(net81),
    .A3(_1281_),
    .B1(\r_error_cnt[10] ),
    .X(_1288_));
 sky130_fd_sc_hd__and3_2 _3096_ (.A(net105),
    .B(_1287_),
    .C(_1288_),
    .X(_0054_));
 sky130_fd_sc_hd__a21o_2 _3097_ (.A1(net81),
    .A2(_1286_),
    .B1(\r_error_cnt[11] ),
    .X(_1289_));
 sky130_fd_sc_hd__o211a_2 _3098_ (.A1(_0777_),
    .A2(_1287_),
    .B1(_1289_),
    .C1(net105),
    .X(_0055_));
 sky130_fd_sc_hd__nand3_2 _3099_ (.A(\r_error_cnt[11] ),
    .B(\r_error_cnt[12] ),
    .C(_1286_),
    .Y(_1290_));
 sky130_fd_sc_hd__a21o_2 _3100_ (.A1(net82),
    .A2(_1290_),
    .B1(_1263_),
    .X(_1291_));
 sky130_fd_sc_hd__and3_2 _3101_ (.A(\r_error_cnt[11] ),
    .B(net82),
    .C(_1286_),
    .X(_1292_));
 sky130_fd_sc_hd__o211a_2 _3102_ (.A1(net966),
    .A2(_1292_),
    .B1(_1291_),
    .C1(net105),
    .X(_0056_));
 sky130_fd_sc_hd__o21ai_2 _3103_ (.A1(net83),
    .A2(_1290_),
    .B1(_0778_),
    .Y(_1293_));
 sky130_fd_sc_hd__o211a_2 _3104_ (.A1(_0778_),
    .A2(_1291_),
    .B1(_1293_),
    .C1(net105),
    .X(_0057_));
 sky130_fd_sc_hd__a31o_2 _3105_ (.A1(\r_error_cnt[12] ),
    .A2(\r_error_cnt[13] ),
    .A3(_1292_),
    .B1(\r_error_cnt[14] ),
    .X(_1294_));
 sky130_fd_sc_hd__nand2_2 _3106_ (.A(\r_error_cnt[13] ),
    .B(\r_error_cnt[14] ),
    .Y(_1295_));
 sky130_fd_sc_hd__nor2_2 _3107_ (.A(_1290_),
    .B(_1295_),
    .Y(_1296_));
 sky130_fd_sc_hd__o21ai_2 _3108_ (.A1(net83),
    .A2(_1296_),
    .B1(_1264_),
    .Y(_1297_));
 sky130_fd_sc_hd__and3_2 _3109_ (.A(net105),
    .B(_1294_),
    .C(_1297_),
    .X(_0058_));
 sky130_fd_sc_hd__a21o_2 _3110_ (.A1(net82),
    .A2(_1296_),
    .B1(\r_error_cnt[15] ),
    .X(_1298_));
 sky130_fd_sc_hd__o211a_2 _3111_ (.A1(_0779_),
    .A2(_1297_),
    .B1(_1298_),
    .C1(net106),
    .X(_0059_));
 sky130_fd_sc_hd__and3_2 _3112_ (.A(\r_error_cnt[15] ),
    .B(\r_error_cnt[16] ),
    .C(_1296_),
    .X(_1299_));
 sky130_fd_sc_hd__o21ai_2 _3113_ (.A1(net83),
    .A2(_1299_),
    .B1(_1264_),
    .Y(_1300_));
 sky130_fd_sc_hd__a31o_2 _3114_ (.A1(\r_error_cnt[15] ),
    .A2(net81),
    .A3(_1296_),
    .B1(\r_error_cnt[16] ),
    .X(_1301_));
 sky130_fd_sc_hd__and3_2 _3115_ (.A(net106),
    .B(_1300_),
    .C(_1301_),
    .X(_0060_));
 sky130_fd_sc_hd__a21o_2 _3116_ (.A1(net81),
    .A2(_1299_),
    .B1(\r_error_cnt[17] ),
    .X(_1302_));
 sky130_fd_sc_hd__o211a_2 _3117_ (.A1(_0780_),
    .A2(_1300_),
    .B1(_1302_),
    .C1(net106),
    .X(_0061_));
 sky130_fd_sc_hd__nor2_2 _3118_ (.A(net110),
    .B(_1264_),
    .Y(_1303_));
 sky130_fd_sc_hd__and4_2 _3119_ (.A(\r_error_cnt[15] ),
    .B(\r_error_cnt[16] ),
    .C(\r_error_cnt[17] ),
    .D(_1296_),
    .X(_1304_));
 sky130_fd_sc_hd__or2_2 _3120_ (.A(\r_error_cnt[18] ),
    .B(_1304_),
    .X(_1305_));
 sky130_fd_sc_hd__and2_2 _3121_ (.A(\r_error_cnt[16] ),
    .B(\r_error_cnt[17] ),
    .X(_1306_));
 sky130_fd_sc_hd__and4_2 _3122_ (.A(\r_error_cnt[15] ),
    .B(\r_error_cnt[18] ),
    .C(_1296_),
    .D(_1306_),
    .X(_1307_));
 sky130_fd_sc_hd__inv_2 _3123_ (.A(_1307_),
    .Y(_1308_));
 sky130_fd_sc_hd__a32o_2 _3124_ (.A1(_0908_),
    .A2(_1305_),
    .A3(_1308_),
    .B1(_1303_),
    .B2(net748),
    .X(_0062_));
 sky130_fd_sc_hd__xor2_2 _3125_ (.A(\r_error_cnt[19] ),
    .B(_1307_),
    .X(_1309_));
 sky130_fd_sc_hd__and3_2 _3126_ (.A(\r_error_cnt[19] ),
    .B(net96),
    .C(_1262_),
    .X(_1310_));
 sky130_fd_sc_hd__a21oi_2 _3127_ (.A1(net81),
    .A2(_1309_),
    .B1(_1310_),
    .Y(_1311_));
 sky130_fd_sc_hd__nor2_2 _3128_ (.A(net110),
    .B(_1311_),
    .Y(_0063_));
 sky130_fd_sc_hd__and4_2 _3129_ (.A(\r_error_cnt[18] ),
    .B(\r_error_cnt[19] ),
    .C(\r_error_cnt[20] ),
    .D(_1304_),
    .X(_1312_));
 sky130_fd_sc_hd__inv_2 _3130_ (.A(_1312_),
    .Y(_1313_));
 sky130_fd_sc_hd__a21o_2 _3131_ (.A1(\r_error_cnt[19] ),
    .A2(_1307_),
    .B1(\r_error_cnt[20] ),
    .X(_1314_));
 sky130_fd_sc_hd__a32o_2 _3132_ (.A1(_0908_),
    .A2(_1313_),
    .A3(_1314_),
    .B1(_1303_),
    .B2(net730),
    .X(_0065_));
 sky130_fd_sc_hd__and2_2 _3133_ (.A(\r_error_cnt[21] ),
    .B(_1312_),
    .X(_1315_));
 sky130_fd_sc_hd__nor2_2 _3134_ (.A(net83),
    .B(_1315_),
    .Y(_1316_));
 sky130_fd_sc_hd__o21a_2 _3135_ (.A1(\r_error_cnt[21] ),
    .A2(_1312_),
    .B1(_1316_),
    .X(_1317_));
 sky130_fd_sc_hd__and3_2 _3136_ (.A(\r_error_cnt[21] ),
    .B(net96),
    .C(_1262_),
    .X(_1318_));
 sky130_fd_sc_hd__o21a_2 _3137_ (.A1(_1317_),
    .A2(_1318_),
    .B1(net108),
    .X(_0066_));
 sky130_fd_sc_hd__or2_2 _3138_ (.A(\r_error_cnt[22] ),
    .B(_1315_),
    .X(_1319_));
 sky130_fd_sc_hd__nand2_2 _3139_ (.A(\r_error_cnt[22] ),
    .B(_1315_),
    .Y(_1320_));
 sky130_fd_sc_hd__a32o_2 _3140_ (.A1(_0908_),
    .A2(_1319_),
    .A3(_1320_),
    .B1(_1303_),
    .B2(net832),
    .X(_0067_));
 sky130_fd_sc_hd__a31o_2 _3141_ (.A1(\r_error_cnt[23] ),
    .A2(_0821_),
    .A3(net94),
    .B1(net82),
    .X(_1321_));
 sky130_fd_sc_hd__a31o_2 _3142_ (.A1(\r_error_cnt[21] ),
    .A2(\r_error_cnt[22] ),
    .A3(_1312_),
    .B1(\r_error_cnt[23] ),
    .X(_1322_));
 sky130_fd_sc_hd__and3_2 _3143_ (.A(\r_error_cnt[22] ),
    .B(\r_error_cnt[23] ),
    .C(_1315_),
    .X(_1323_));
 sky130_fd_sc_hd__inv_2 _3144_ (.A(_1323_),
    .Y(_1324_));
 sky130_fd_sc_hd__and3_2 _3145_ (.A(_1321_),
    .B(_1322_),
    .C(_1324_),
    .X(_1325_));
 sky130_fd_sc_hd__o21a_2 _3146_ (.A1(net104),
    .A2(_1261_),
    .B1(net94),
    .X(_1326_));
 sky130_fd_sc_hd__a211o_2 _3147_ (.A1(\r_error_cnt[23] ),
    .A2(_1326_),
    .B1(_1325_),
    .C1(net179),
    .X(_1327_));
 sky130_fd_sc_hd__a21bo_2 _3148_ (.A1(\r_error_cnt[23] ),
    .A2(net94),
    .B1_N(net179),
    .X(_1328_));
 sky130_fd_sc_hd__and3_2 _3149_ (.A(net107),
    .B(_1327_),
    .C(_1328_),
    .X(_0068_));
 sky130_fd_sc_hd__and2_2 _3150_ (.A(\r_error_cnt[24] ),
    .B(_1323_),
    .X(_1329_));
 sky130_fd_sc_hd__o21ai_2 _3151_ (.A1(\r_error_cnt[24] ),
    .A2(_1323_),
    .B1(_0908_),
    .Y(_1330_));
 sky130_fd_sc_hd__a2bb2o_2 _3152_ (.A1_N(_1329_),
    .A2_N(_1330_),
    .B1(net942),
    .B2(_1303_),
    .X(_0069_));
 sky130_fd_sc_hd__nor2_2 _3153_ (.A(\r_error_cnt[25] ),
    .B(_1329_),
    .Y(_1331_));
 sky130_fd_sc_hd__a211o_2 _3154_ (.A1(\r_error_cnt[25] ),
    .A2(_1329_),
    .B1(_1331_),
    .C1(_0906_),
    .X(_1332_));
 sky130_fd_sc_hd__nand2_2 _3155_ (.A(\r_error_cnt[25] ),
    .B(_1263_),
    .Y(_1333_));
 sky130_fd_sc_hd__a21oi_2 _3156_ (.A1(_1332_),
    .A2(_1333_),
    .B1(net110),
    .Y(_0070_));
 sky130_fd_sc_hd__and3_2 _3157_ (.A(\r_error_cnt[25] ),
    .B(\r_error_cnt[26] ),
    .C(_1329_),
    .X(_1334_));
 sky130_fd_sc_hd__inv_2 _3158_ (.A(_1334_),
    .Y(_1335_));
 sky130_fd_sc_hd__a31o_2 _3159_ (.A1(\r_error_cnt[24] ),
    .A2(\r_error_cnt[25] ),
    .A3(_1323_),
    .B1(\r_error_cnt[26] ),
    .X(_1336_));
 sky130_fd_sc_hd__a32o_2 _3160_ (.A1(_0908_),
    .A2(_1335_),
    .A3(_1336_),
    .B1(_1303_),
    .B2(net721),
    .X(_0071_));
 sky130_fd_sc_hd__a31o_2 _3161_ (.A1(\r_error_cnt[27] ),
    .A2(_0821_),
    .A3(net94),
    .B1(net82),
    .X(_1337_));
 sky130_fd_sc_hd__o21a_2 _3162_ (.A1(\r_error_cnt[27] ),
    .A2(_1334_),
    .B1(_1337_),
    .X(_1338_));
 sky130_fd_sc_hd__nand2_2 _3163_ (.A(\r_error_cnt[27] ),
    .B(_1334_),
    .Y(_1339_));
 sky130_fd_sc_hd__a221o_2 _3164_ (.A1(\r_error_cnt[27] ),
    .A2(_1326_),
    .B1(_1338_),
    .B2(_1339_),
    .C1(net179),
    .X(_1340_));
 sky130_fd_sc_hd__a21bo_2 _3165_ (.A1(\r_error_cnt[27] ),
    .A2(net94),
    .B1_N(net179),
    .X(_1341_));
 sky130_fd_sc_hd__and3_2 _3166_ (.A(net107),
    .B(_1340_),
    .C(_1341_),
    .X(_0072_));
 sky130_fd_sc_hd__and3_2 _3167_ (.A(\r_error_cnt[28] ),
    .B(_0821_),
    .C(net94),
    .X(_1342_));
 sky130_fd_sc_hd__o2bb2a_2 _3168_ (.A1_N(_0781_),
    .A2_N(_1339_),
    .B1(_1342_),
    .B2(net82),
    .X(_1343_));
 sky130_fd_sc_hd__nor2_2 _3169_ (.A(_0781_),
    .B(_1339_),
    .Y(_1344_));
 sky130_fd_sc_hd__inv_2 _3170_ (.A(_1344_),
    .Y(_1345_));
 sky130_fd_sc_hd__a221o_2 _3171_ (.A1(\r_error_cnt[28] ),
    .A2(_1326_),
    .B1(_1343_),
    .B2(_1345_),
    .C1(net179),
    .X(_1346_));
 sky130_fd_sc_hd__o21ai_2 _3172_ (.A1(_0781_),
    .A2(_1147_),
    .B1(net179),
    .Y(_1347_));
 sky130_fd_sc_hd__and3_2 _3173_ (.A(net107),
    .B(_1346_),
    .C(_1347_),
    .X(_0073_));
 sky130_fd_sc_hd__a31o_2 _3174_ (.A1(\r_error_cnt[29] ),
    .A2(_0821_),
    .A3(net94),
    .B1(net82),
    .X(_1348_));
 sky130_fd_sc_hd__o21a_2 _3175_ (.A1(\r_error_cnt[29] ),
    .A2(_1344_),
    .B1(_1348_),
    .X(_1349_));
 sky130_fd_sc_hd__and4_2 _3176_ (.A(\r_error_cnt[27] ),
    .B(\r_error_cnt[28] ),
    .C(\r_error_cnt[29] ),
    .D(_1334_),
    .X(_1350_));
 sky130_fd_sc_hd__inv_2 _3177_ (.A(_1350_),
    .Y(_1351_));
 sky130_fd_sc_hd__a221o_2 _3178_ (.A1(\r_error_cnt[29] ),
    .A2(_1326_),
    .B1(_1349_),
    .B2(_1351_),
    .C1(net179),
    .X(_1352_));
 sky130_fd_sc_hd__a21bo_2 _3179_ (.A1(\r_error_cnt[29] ),
    .A2(net94),
    .B1_N(net179),
    .X(_1353_));
 sky130_fd_sc_hd__and3_2 _3180_ (.A(net107),
    .B(_1352_),
    .C(_1353_),
    .X(_0074_));
 sky130_fd_sc_hd__a31o_2 _3181_ (.A1(\r_error_cnt[30] ),
    .A2(_0821_),
    .A3(net94),
    .B1(net82),
    .X(_1354_));
 sky130_fd_sc_hd__o21a_2 _3182_ (.A1(\r_error_cnt[30] ),
    .A2(_1350_),
    .B1(_1354_),
    .X(_1355_));
 sky130_fd_sc_hd__and2_2 _3183_ (.A(\r_error_cnt[30] ),
    .B(_1350_),
    .X(_1356_));
 sky130_fd_sc_hd__inv_2 _3184_ (.A(_1356_),
    .Y(_1357_));
 sky130_fd_sc_hd__a221o_2 _3185_ (.A1(\r_error_cnt[30] ),
    .A2(_1326_),
    .B1(_1355_),
    .B2(_1357_),
    .C1(net179),
    .X(_1358_));
 sky130_fd_sc_hd__a21bo_2 _3186_ (.A1(\r_error_cnt[30] ),
    .A2(net94),
    .B1_N(_1260_),
    .X(_1359_));
 sky130_fd_sc_hd__and3_2 _3187_ (.A(net107),
    .B(_1358_),
    .C(_1359_),
    .X(_0076_));
 sky130_fd_sc_hd__or2_2 _3188_ (.A(\r_error_cnt[31] ),
    .B(_1356_),
    .X(_1360_));
 sky130_fd_sc_hd__and3_2 _3189_ (.A(\r_error_cnt[31] ),
    .B(_0821_),
    .C(net95),
    .X(_1361_));
 sky130_fd_sc_hd__o2bb2a_2 _3190_ (.A1_N(\r_error_cnt[31] ),
    .A2_N(_1356_),
    .B1(_1361_),
    .B2(_0907_),
    .X(_1362_));
 sky130_fd_sc_hd__a221o_2 _3191_ (.A1(\r_error_cnt[31] ),
    .A2(_1326_),
    .B1(_1360_),
    .B2(_1362_),
    .C1(_1260_),
    .X(_1363_));
 sky130_fd_sc_hd__a21bo_2 _3192_ (.A1(\r_error_cnt[31] ),
    .A2(net95),
    .B1_N(_1260_),
    .X(_1364_));
 sky130_fd_sc_hd__and3_2 _3193_ (.A(net107),
    .B(_1363_),
    .C(_1364_),
    .X(_0077_));
 sky130_fd_sc_hd__nand2_2 _3194_ (.A(_0820_),
    .B(_1147_),
    .Y(_1365_));
 sky130_fd_sc_hd__and2_2 _3195_ (.A(net109),
    .B(_1365_),
    .X(_1366_));
 sky130_fd_sc_hd__inv_2 _3196_ (.A(net44),
    .Y(_1367_));
 sky130_fd_sc_hd__a21oi_2 _3197_ (.A1(\r_sample_cnt[0] ),
    .A2(net103),
    .B1(_1367_),
    .Y(_1368_));
 sky130_fd_sc_hd__o21a_2 _3198_ (.A1(net953),
    .A2(net103),
    .B1(_1368_),
    .X(_0085_));
 sky130_fd_sc_hd__a31o_2 _3199_ (.A1(\qstate[2] ),
    .A2(\r_sample_cnt[0] ),
    .A3(_0811_),
    .B1(\r_sample_cnt[1] ),
    .X(_1369_));
 sky130_fd_sc_hd__nand3_2 _3200_ (.A(\r_sample_cnt[0] ),
    .B(\r_sample_cnt[1] ),
    .C(net103),
    .Y(_1370_));
 sky130_fd_sc_hd__and3_2 _3201_ (.A(net43),
    .B(_1369_),
    .C(_1370_),
    .X(_0096_));
 sky130_fd_sc_hd__nand2_2 _3202_ (.A(_0782_),
    .B(_1370_),
    .Y(_1371_));
 sky130_fd_sc_hd__or2_2 _3203_ (.A(_0782_),
    .B(_1370_),
    .X(_1372_));
 sky130_fd_sc_hd__and3_2 _3204_ (.A(net44),
    .B(_1371_),
    .C(_1372_),
    .X(_0107_));
 sky130_fd_sc_hd__and4_2 _3205_ (.A(\r_sample_cnt[0] ),
    .B(\r_sample_cnt[1] ),
    .C(\r_sample_cnt[2] ),
    .D(\r_sample_cnt[3] ),
    .X(_1373_));
 sky130_fd_sc_hd__a221oi_2 _3206_ (.A1(_0783_),
    .A2(_1372_),
    .B1(_1373_),
    .B2(net104),
    .C1(_1367_),
    .Y(_0110_));
 sky130_fd_sc_hd__a31o_2 _3207_ (.A1(\qstate[2] ),
    .A2(_0811_),
    .A3(_1373_),
    .B1(\r_sample_cnt[4] ),
    .X(_1374_));
 sky130_fd_sc_hd__and3_2 _3208_ (.A(\r_sample_cnt[4] ),
    .B(net104),
    .C(_1373_),
    .X(_1375_));
 sky130_fd_sc_hd__and3b_2 _3209_ (.A_N(_1375_),
    .B(net44),
    .C(_1374_),
    .X(_0111_));
 sky130_fd_sc_hd__a21oi_2 _3210_ (.A1(\r_sample_cnt[5] ),
    .A2(_1365_),
    .B1(_1375_),
    .Y(_1376_));
 sky130_fd_sc_hd__and2_2 _3211_ (.A(\r_sample_cnt[4] ),
    .B(\r_sample_cnt[5] ),
    .X(_1377_));
 sky130_fd_sc_hd__and3_2 _3212_ (.A(net104),
    .B(_1373_),
    .C(_1377_),
    .X(_1378_));
 sky130_fd_sc_hd__nor3_2 _3213_ (.A(net112),
    .B(_1376_),
    .C(_1378_),
    .Y(_0112_));
 sky130_fd_sc_hd__and2_2 _3214_ (.A(\r_sample_cnt[6] ),
    .B(_1378_),
    .X(_1379_));
 sky130_fd_sc_hd__o21ai_2 _3215_ (.A1(net935),
    .A2(_1378_),
    .B1(net44),
    .Y(_1380_));
 sky130_fd_sc_hd__nor2_2 _3216_ (.A(_1379_),
    .B(_1380_),
    .Y(_0113_));
 sky130_fd_sc_hd__a22oi_2 _3217_ (.A1(\r_sample_cnt[7] ),
    .A2(net44),
    .B1(_1379_),
    .B2(net109),
    .Y(_1381_));
 sky130_fd_sc_hd__a21oi_2 _3218_ (.A1(net720),
    .A2(_1379_),
    .B1(_1381_),
    .Y(_0114_));
 sky130_fd_sc_hd__a31o_2 _3219_ (.A1(\r_sample_cnt[6] ),
    .A2(\r_sample_cnt[7] ),
    .A3(_1378_),
    .B1(\r_sample_cnt[8] ),
    .X(_1382_));
 sky130_fd_sc_hd__and3_2 _3220_ (.A(\r_sample_cnt[7] ),
    .B(\r_sample_cnt[8] ),
    .C(_1379_),
    .X(_1383_));
 sky130_fd_sc_hd__and3b_2 _3221_ (.A_N(_1383_),
    .B(net44),
    .C(_1382_),
    .X(_0115_));
 sky130_fd_sc_hd__a22oi_2 _3222_ (.A1(\r_sample_cnt[9] ),
    .A2(net44),
    .B1(_1383_),
    .B2(net109),
    .Y(_1384_));
 sky130_fd_sc_hd__and3_2 _3223_ (.A(\r_sample_cnt[6] ),
    .B(\r_sample_cnt[7] ),
    .C(\r_sample_cnt[8] ),
    .X(_1385_));
 sky130_fd_sc_hd__and2_2 _3224_ (.A(\r_sample_cnt[9] ),
    .B(_1385_),
    .X(_1386_));
 sky130_fd_sc_hd__a21oi_2 _3225_ (.A1(net828),
    .A2(_1383_),
    .B1(_1384_),
    .Y(_0116_));
 sky130_fd_sc_hd__a21o_2 _3226_ (.A1(_1378_),
    .A2(_1386_),
    .B1(\r_sample_cnt[10] ),
    .X(_1387_));
 sky130_fd_sc_hd__nand3_2 _3227_ (.A(\r_sample_cnt[9] ),
    .B(\r_sample_cnt[10] ),
    .C(_1383_),
    .Y(_1388_));
 sky130_fd_sc_hd__and3_2 _3228_ (.A(net44),
    .B(_1387_),
    .C(_1388_),
    .X(_0086_));
 sky130_fd_sc_hd__nand2_2 _3229_ (.A(\r_sample_cnt[11] ),
    .B(_1365_),
    .Y(_1389_));
 sky130_fd_sc_hd__mux2_1 _3230_ (.A0(\r_sample_cnt[11] ),
    .A1(_1389_),
    .S(_1388_),
    .X(_1390_));
 sky130_fd_sc_hd__nor2_2 _3231_ (.A(net112),
    .B(_1390_),
    .Y(_0087_));
 sky130_fd_sc_hd__a41o_2 _3232_ (.A1(\r_sample_cnt[10] ),
    .A2(\r_sample_cnt[11] ),
    .A3(_1378_),
    .A4(_1386_),
    .B1(\r_sample_cnt[12] ),
    .X(_1391_));
 sky130_fd_sc_hd__and3_2 _3233_ (.A(\r_sample_cnt[10] ),
    .B(\r_sample_cnt[11] ),
    .C(\r_sample_cnt[12] ),
    .X(_1392_));
 sky130_fd_sc_hd__and3_2 _3234_ (.A(_1378_),
    .B(_1386_),
    .C(_1392_),
    .X(_1393_));
 sky130_fd_sc_hd__and4_2 _3235_ (.A(\r_sample_cnt[9] ),
    .B(\r_sample_cnt[10] ),
    .C(\r_sample_cnt[11] ),
    .D(\r_sample_cnt[12] ),
    .X(_1394_));
 sky130_fd_sc_hd__and4_2 _3236_ (.A(_1373_),
    .B(_1377_),
    .C(_1385_),
    .D(_1394_),
    .X(_1395_));
 sky130_fd_sc_hd__and4_2 _3237_ (.A(\r_sample_cnt[10] ),
    .B(\r_sample_cnt[11] ),
    .C(\r_sample_cnt[12] ),
    .D(_1373_),
    .X(_1396_));
 sky130_fd_sc_hd__and3b_2 _3238_ (.A_N(_1393_),
    .B(_1366_),
    .C(_1391_),
    .X(_0088_));
 sky130_fd_sc_hd__nor2_2 _3239_ (.A(\r_sample_cnt[13] ),
    .B(_1393_),
    .Y(_1397_));
 sky130_fd_sc_hd__a211oi_2 _3240_ (.A1(\r_sample_cnt[13] ),
    .A2(_1393_),
    .B1(_1397_),
    .C1(_1367_),
    .Y(_0089_));
 sky130_fd_sc_hd__a31o_2 _3241_ (.A1(\r_sample_cnt[13] ),
    .A2(net104),
    .A3(_1395_),
    .B1(\r_sample_cnt[14] ),
    .X(_1398_));
 sky130_fd_sc_hd__nand3_2 _3242_ (.A(\r_sample_cnt[13] ),
    .B(\r_sample_cnt[14] ),
    .C(_1393_),
    .Y(_1399_));
 sky130_fd_sc_hd__and2_2 _3243_ (.A(\r_sample_cnt[13] ),
    .B(\r_sample_cnt[14] ),
    .X(_1400_));
 sky130_fd_sc_hd__and3_2 _3244_ (.A(net43),
    .B(_1398_),
    .C(_1399_),
    .X(_0090_));
 sky130_fd_sc_hd__a21boi_2 _3245_ (.A1(\r_sample_cnt[15] ),
    .A2(_1365_),
    .B1_N(_1399_),
    .Y(_1401_));
 sky130_fd_sc_hd__and3_2 _3246_ (.A(\r_sample_cnt[15] ),
    .B(_1393_),
    .C(_1400_),
    .X(_1402_));
 sky130_fd_sc_hd__and3_2 _3247_ (.A(\r_sample_cnt[15] ),
    .B(_1395_),
    .C(_1400_),
    .X(_1403_));
 sky130_fd_sc_hd__nor3_2 _3248_ (.A(net111),
    .B(_1401_),
    .C(_1402_),
    .Y(_0091_));
 sky130_fd_sc_hd__or2_2 _3249_ (.A(\r_sample_cnt[16] ),
    .B(_1402_),
    .X(_1404_));
 sky130_fd_sc_hd__nand2_2 _3250_ (.A(\r_sample_cnt[16] ),
    .B(_1402_),
    .Y(_1405_));
 sky130_fd_sc_hd__and3_2 _3251_ (.A(net43),
    .B(_1404_),
    .C(_1405_),
    .X(_0092_));
 sky130_fd_sc_hd__a22o_2 _3252_ (.A1(\r_sample_cnt[17] ),
    .A2(_1365_),
    .B1(_1402_),
    .B2(\r_sample_cnt[16] ),
    .X(_1406_));
 sky130_fd_sc_hd__o211a_2 _3253_ (.A1(_0784_),
    .A2(_1405_),
    .B1(_1406_),
    .C1(net108),
    .X(_0093_));
 sky130_fd_sc_hd__a31o_2 _3254_ (.A1(\r_sample_cnt[16] ),
    .A2(\r_sample_cnt[17] ),
    .A3(_1402_),
    .B1(\r_sample_cnt[18] ),
    .X(_1407_));
 sky130_fd_sc_hd__and3_2 _3255_ (.A(\r_sample_cnt[16] ),
    .B(\r_sample_cnt[17] ),
    .C(\r_sample_cnt[18] ),
    .X(_1408_));
 sky130_fd_sc_hd__nand2_2 _3256_ (.A(_1402_),
    .B(_1408_),
    .Y(_1409_));
 sky130_fd_sc_hd__and4_2 _3257_ (.A(\r_sample_cnt[16] ),
    .B(\r_sample_cnt[17] ),
    .C(\r_sample_cnt[18] ),
    .D(_1403_),
    .X(_1410_));
 sky130_fd_sc_hd__and3_2 _3258_ (.A(net43),
    .B(_1407_),
    .C(_1409_),
    .X(_0094_));
 sky130_fd_sc_hd__a22o_2 _3259_ (.A1(\r_sample_cnt[19] ),
    .A2(_1365_),
    .B1(_1410_),
    .B2(net104),
    .X(_1411_));
 sky130_fd_sc_hd__nand3_2 _3260_ (.A(\r_sample_cnt[19] ),
    .B(_1402_),
    .C(_1408_),
    .Y(_1412_));
 sky130_fd_sc_hd__and3_2 _3261_ (.A(net108),
    .B(_1411_),
    .C(_1412_),
    .X(_0095_));
 sky130_fd_sc_hd__nand2_2 _3262_ (.A(_0785_),
    .B(_1412_),
    .Y(_1413_));
 sky130_fd_sc_hd__or2_2 _3263_ (.A(_0785_),
    .B(_1412_),
    .X(_1414_));
 sky130_fd_sc_hd__and3_2 _3264_ (.A(net43),
    .B(_1413_),
    .C(_1414_),
    .X(_0097_));
 sky130_fd_sc_hd__a22o_2 _3265_ (.A1(_0786_),
    .A2(net108),
    .B1(net43),
    .B2(_1414_),
    .X(_1415_));
 sky130_fd_sc_hd__a21boi_2 _3266_ (.A1(_0786_),
    .A2(_1414_),
    .B1_N(_1415_),
    .Y(_0098_));
 sky130_fd_sc_hd__and3_2 _3267_ (.A(\r_sample_cnt[19] ),
    .B(\r_sample_cnt[20] ),
    .C(\r_sample_cnt[21] ),
    .X(_1416_));
 sky130_fd_sc_hd__and4_2 _3268_ (.A(\r_sample_cnt[15] ),
    .B(_1400_),
    .C(_1408_),
    .D(_1416_),
    .X(_1417_));
 sky130_fd_sc_hd__and4_2 _3269_ (.A(_1377_),
    .B(_1386_),
    .C(_1396_),
    .D(_1417_),
    .X(_1418_));
 sky130_fd_sc_hd__and4_2 _3270_ (.A(\r_sample_cnt[19] ),
    .B(\r_sample_cnt[20] ),
    .C(\r_sample_cnt[21] ),
    .D(_1410_),
    .X(_1419_));
 sky130_fd_sc_hd__a22oi_2 _3271_ (.A1(net959),
    .A2(net43),
    .B1(_1419_),
    .B2(_0121_),
    .Y(_1420_));
 sky130_fd_sc_hd__and3_2 _3272_ (.A(\r_sample_cnt[22] ),
    .B(net103),
    .C(_1418_),
    .X(_1421_));
 sky130_fd_sc_hd__nor2_2 _3273_ (.A(_1420_),
    .B(_1421_),
    .Y(_0099_));
 sky130_fd_sc_hd__and3_2 _3274_ (.A(\r_sample_cnt[22] ),
    .B(\r_sample_cnt[23] ),
    .C(_1418_),
    .X(_1422_));
 sky130_fd_sc_hd__nand2_2 _3275_ (.A(net103),
    .B(_1422_),
    .Y(_1423_));
 sky130_fd_sc_hd__o211a_2 _3276_ (.A1(net948),
    .A2(_1421_),
    .B1(_1423_),
    .C1(net43),
    .X(_0100_));
 sky130_fd_sc_hd__or2_2 _3277_ (.A(\r_sample_cnt[24] ),
    .B(_1422_),
    .X(_1424_));
 sky130_fd_sc_hd__and4_2 _3278_ (.A(\r_sample_cnt[24] ),
    .B(net107),
    .C(_0820_),
    .D(net95),
    .X(_1425_));
 sky130_fd_sc_hd__nand2_2 _3279_ (.A(\r_sample_cnt[24] ),
    .B(_1422_),
    .Y(_1426_));
 sky130_fd_sc_hd__and4_2 _3280_ (.A(\r_sample_cnt[22] ),
    .B(\r_sample_cnt[23] ),
    .C(\r_sample_cnt[24] ),
    .D(_1419_),
    .X(_1427_));
 sky130_fd_sc_hd__a31o_2 _3281_ (.A1(_0121_),
    .A2(_1424_),
    .A3(_1426_),
    .B1(_1425_),
    .X(_0101_));
 sky130_fd_sc_hd__a31o_2 _3282_ (.A1(\r_sample_cnt[24] ),
    .A2(net103),
    .A3(_1422_),
    .B1(\r_sample_cnt[25] ),
    .X(_1428_));
 sky130_fd_sc_hd__nand4_2 _3283_ (.A(\r_sample_cnt[24] ),
    .B(\r_sample_cnt[25] ),
    .C(net103),
    .D(_1422_),
    .Y(_1429_));
 sky130_fd_sc_hd__and3_2 _3284_ (.A(net43),
    .B(_1428_),
    .C(_1429_),
    .X(_0102_));
 sky130_fd_sc_hd__and3_2 _3285_ (.A(\r_sample_cnt[24] ),
    .B(\r_sample_cnt[25] ),
    .C(_1422_),
    .X(_1430_));
 sky130_fd_sc_hd__xor2_2 _3286_ (.A(\r_sample_cnt[26] ),
    .B(_1430_),
    .X(_1431_));
 sky130_fd_sc_hd__a31o_2 _3287_ (.A1(\r_sample_cnt[26] ),
    .A2(net87),
    .A3(net95),
    .B1(net84),
    .X(_1432_));
 sky130_fd_sc_hd__o21a_2 _3288_ (.A1(net176),
    .A2(_1431_),
    .B1(_1432_),
    .X(_1433_));
 sky130_fd_sc_hd__nor2_2 _3289_ (.A(\qstate[2] ),
    .B(net111),
    .Y(_1434_));
 sky130_fd_sc_hd__a31o_2 _3290_ (.A1(\r_sample_cnt[26] ),
    .A2(net95),
    .A3(net63),
    .B1(_1433_),
    .X(_0103_));
 sky130_fd_sc_hd__a41o_2 _3291_ (.A1(\r_sample_cnt[25] ),
    .A2(\r_sample_cnt[26] ),
    .A3(net103),
    .A4(_1427_),
    .B1(\r_sample_cnt[27] ),
    .X(_1435_));
 sky130_fd_sc_hd__and4_2 _3292_ (.A(\r_sample_cnt[25] ),
    .B(\r_sample_cnt[26] ),
    .C(\r_sample_cnt[27] ),
    .D(_1427_),
    .X(_1436_));
 sky130_fd_sc_hd__nand2_2 _3293_ (.A(net103),
    .B(_1436_),
    .Y(_1437_));
 sky130_fd_sc_hd__and3_2 _3294_ (.A(net43),
    .B(_1435_),
    .C(_1437_),
    .X(_0104_));
 sky130_fd_sc_hd__nor2_2 _3295_ (.A(\r_sample_cnt[28] ),
    .B(_1436_),
    .Y(_1438_));
 sky130_fd_sc_hd__and2_2 _3296_ (.A(\r_sample_cnt[28] ),
    .B(_1436_),
    .X(_1439_));
 sky130_fd_sc_hd__o21ai_2 _3297_ (.A1(_1438_),
    .A2(_1439_),
    .B1(_0811_),
    .Y(_1440_));
 sky130_fd_sc_hd__a31o_2 _3298_ (.A1(\r_sample_cnt[28] ),
    .A2(net87),
    .A3(net95),
    .B1(net84),
    .X(_1441_));
 sky130_fd_sc_hd__a32o_2 _3299_ (.A1(\r_sample_cnt[28] ),
    .A2(net95),
    .A3(net63),
    .B1(_1440_),
    .B2(_1441_),
    .X(_0105_));
 sky130_fd_sc_hd__a31o_2 _3300_ (.A1(\r_sample_cnt[28] ),
    .A2(net103),
    .A3(_1436_),
    .B1(\r_sample_cnt[29] ),
    .X(_1442_));
 sky130_fd_sc_hd__and3_2 _3301_ (.A(\r_sample_cnt[28] ),
    .B(\r_sample_cnt[29] ),
    .C(_1436_),
    .X(_1443_));
 sky130_fd_sc_hd__nand2_2 _3302_ (.A(\r_sample_cnt[29] ),
    .B(_1439_),
    .Y(_1444_));
 sky130_fd_sc_hd__o211a_2 _3303_ (.A1(_0820_),
    .A2(_1444_),
    .B1(_1442_),
    .C1(net44),
    .X(_0106_));
 sky130_fd_sc_hd__or2_2 _3304_ (.A(\r_sample_cnt[30] ),
    .B(_1443_),
    .X(_1445_));
 sky130_fd_sc_hd__nand2_2 _3305_ (.A(\r_sample_cnt[30] ),
    .B(_1443_),
    .Y(_1446_));
 sky130_fd_sc_hd__a21o_2 _3306_ (.A1(_1445_),
    .A2(_1446_),
    .B1(net176),
    .X(_1447_));
 sky130_fd_sc_hd__a31o_2 _3307_ (.A1(\r_sample_cnt[30] ),
    .A2(net87),
    .A3(net95),
    .B1(net84),
    .X(_1448_));
 sky130_fd_sc_hd__a32o_2 _3308_ (.A1(\r_sample_cnt[30] ),
    .A2(net95),
    .A3(net63),
    .B1(_1447_),
    .B2(_1448_),
    .X(_0108_));
 sky130_fd_sc_hd__a31o_2 _3309_ (.A1(\r_sample_cnt[31] ),
    .A2(net87),
    .A3(net96),
    .B1(net84),
    .X(_1449_));
 sky130_fd_sc_hd__nor2_2 _3310_ (.A(\r_sample_cnt[31] ),
    .B(_1444_),
    .Y(_1450_));
 sky130_fd_sc_hd__a221o_2 _3311_ (.A1(\r_sample_cnt[31] ),
    .A2(_1446_),
    .B1(_1450_),
    .B2(\r_sample_cnt[30] ),
    .C1(net176),
    .X(_1451_));
 sky130_fd_sc_hd__a32o_2 _3312_ (.A1(\r_sample_cnt[31] ),
    .A2(net96),
    .A3(net63),
    .B1(_1449_),
    .B2(_1451_),
    .X(_0109_));
 sky130_fd_sc_hd__and3b_2 _3313_ (.A_N(_1103_),
    .B(\r_ctrl[0] ),
    .C(\r_ctrl[3] ),
    .X(_1452_));
 sky130_fd_sc_hd__and2b_2 _3314_ (.A_N(\ms_div[0] ),
    .B(net36),
    .X(_0037_));
 sky130_fd_sc_hd__o21ai_2 _3315_ (.A1(\ms_div[1] ),
    .A2(\ms_div[0] ),
    .B1(net37),
    .Y(_1453_));
 sky130_fd_sc_hd__a21oi_2 _3316_ (.A1(net688),
    .A2(\ms_div[0] ),
    .B1(_1453_),
    .Y(_0044_));
 sky130_fd_sc_hd__a21o_2 _3317_ (.A1(\ms_div[1] ),
    .A2(\ms_div[0] ),
    .B1(\ms_div[2] ),
    .X(_1454_));
 sky130_fd_sc_hd__and3_2 _3318_ (.A(_1098_),
    .B(net37),
    .C(_1454_),
    .X(_0045_));
 sky130_fd_sc_hd__a31o_2 _3319_ (.A1(\ms_div[2] ),
    .A2(\ms_div[1] ),
    .A3(\ms_div[0] ),
    .B1(\ms_div[3] ),
    .X(_1455_));
 sky130_fd_sc_hd__and3b_2 _3320_ (.A_N(_1099_),
    .B(net37),
    .C(_1455_),
    .X(_0046_));
 sky130_fd_sc_hd__o21ai_2 _3321_ (.A1(net469),
    .A2(_1099_),
    .B1(net36),
    .Y(_1456_));
 sky130_fd_sc_hd__a21oi_2 _3322_ (.A1(net469),
    .A2(_1099_),
    .B1(_1456_),
    .Y(_0047_));
 sky130_fd_sc_hd__and3_2 _3323_ (.A(\ms_div[4] ),
    .B(\ms_div[5] ),
    .C(_1099_),
    .X(_1457_));
 sky130_fd_sc_hd__a21o_2 _3324_ (.A1(\ms_div[4] ),
    .A2(_1099_),
    .B1(\ms_div[5] ),
    .X(_1458_));
 sky130_fd_sc_hd__and3b_2 _3325_ (.A_N(_1457_),
    .B(_1458_),
    .C(net36),
    .X(_0048_));
 sky130_fd_sc_hd__and2_2 _3326_ (.A(\ms_div[6] ),
    .B(_1457_),
    .X(_1459_));
 sky130_fd_sc_hd__o21ai_2 _3327_ (.A1(net810),
    .A2(_1457_),
    .B1(net36),
    .Y(_1460_));
 sky130_fd_sc_hd__nor2_2 _3328_ (.A(_1459_),
    .B(_1460_),
    .Y(_0049_));
 sky130_fd_sc_hd__and3_2 _3329_ (.A(\ms_div[6] ),
    .B(\ms_div[7] ),
    .C(_1457_),
    .X(_1461_));
 sky130_fd_sc_hd__o21ai_2 _3330_ (.A1(net776),
    .A2(_1459_),
    .B1(net36),
    .Y(_1462_));
 sky130_fd_sc_hd__nor2_2 _3331_ (.A(_1461_),
    .B(_1462_),
    .Y(_0050_));
 sky130_fd_sc_hd__and2_2 _3332_ (.A(\ms_div[8] ),
    .B(_1461_),
    .X(_1463_));
 sky130_fd_sc_hd__o21ai_2 _3333_ (.A1(net793),
    .A2(_1461_),
    .B1(net36),
    .Y(_1464_));
 sky130_fd_sc_hd__nor2_2 _3334_ (.A(_1463_),
    .B(_1464_),
    .Y(_0051_));
 sky130_fd_sc_hd__or2_2 _3335_ (.A(\ms_div[9] ),
    .B(_1463_),
    .X(_1465_));
 sky130_fd_sc_hd__and3_2 _3336_ (.A(\ms_div[9] ),
    .B(\ms_div[8] ),
    .C(_1461_),
    .X(_1466_));
 sky130_fd_sc_hd__and3b_2 _3337_ (.A_N(_1466_),
    .B(net36),
    .C(_1465_),
    .X(_0052_));
 sky130_fd_sc_hd__and3_2 _3338_ (.A(\ms_div[10] ),
    .B(\ms_div[9] ),
    .C(_1463_),
    .X(_1467_));
 sky130_fd_sc_hd__o21ai_2 _3339_ (.A1(net768),
    .A2(_1466_),
    .B1(net36),
    .Y(_1468_));
 sky130_fd_sc_hd__nor2_2 _3340_ (.A(_1467_),
    .B(_1468_),
    .Y(_0038_));
 sky130_fd_sc_hd__and2_2 _3341_ (.A(\ms_div[11] ),
    .B(_1467_),
    .X(_1469_));
 sky130_fd_sc_hd__inv_2 _3342_ (.A(_1469_),
    .Y(_1470_));
 sky130_fd_sc_hd__o211a_2 _3343_ (.A1(net856),
    .A2(_1467_),
    .B1(_1470_),
    .C1(net36),
    .X(_0039_));
 sky130_fd_sc_hd__and3_2 _3344_ (.A(\ms_div[12] ),
    .B(\ms_div[11] ),
    .C(_1467_),
    .X(_1471_));
 sky130_fd_sc_hd__o21ai_2 _3345_ (.A1(net764),
    .A2(_1469_),
    .B1(net36),
    .Y(_1472_));
 sky130_fd_sc_hd__nor2_2 _3346_ (.A(_1471_),
    .B(_1472_),
    .Y(_0040_));
 sky130_fd_sc_hd__o21ai_2 _3347_ (.A1(net526),
    .A2(_1471_),
    .B1(net37),
    .Y(_1473_));
 sky130_fd_sc_hd__a21oi_2 _3348_ (.A1(net526),
    .A2(_1471_),
    .B1(_1473_),
    .Y(_0041_));
 sky130_fd_sc_hd__a21o_2 _3349_ (.A1(\ms_div[13] ),
    .A2(_1471_),
    .B1(\ms_div[14] ),
    .X(_1474_));
 sky130_fd_sc_hd__and3_2 _3350_ (.A(\ms_div[14] ),
    .B(\ms_div[13] ),
    .C(_1471_),
    .X(_1475_));
 sky130_fd_sc_hd__and3b_2 _3351_ (.A_N(_1475_),
    .B(net37),
    .C(_1474_),
    .X(_0042_));
 sky130_fd_sc_hd__o21a_2 _3352_ (.A1(net658),
    .A2(_1475_),
    .B1(net37),
    .X(_0043_));
 sky130_fd_sc_hd__o21ai_2 _3353_ (.A1(\i2c_timeout[1] ),
    .A2(_0794_),
    .B1(\i2c_timeout[0] ),
    .Y(_1476_));
 sky130_fd_sc_hd__or4_2 _3354_ (.A(\i2c_timeout[3] ),
    .B(\i2c_timeout[2] ),
    .C(\i2c_timeout[5] ),
    .D(\i2c_timeout[4] ),
    .X(_1477_));
 sky130_fd_sc_hd__or4_2 _3355_ (.A(\i2c_timeout[7] ),
    .B(\i2c_timeout[6] ),
    .C(\u_i2c.wd[1] ),
    .D(_1477_),
    .X(_1478_));
 sky130_fd_sc_hd__a21oi_2 _3356_ (.A1(_1476_),
    .A2(_1478_),
    .B1(\u_i2c.wd[0] ),
    .Y(_1479_));
 sky130_fd_sc_hd__a221o_2 _3357_ (.A1(\i2c_timeout[2] ),
    .A2(_0793_),
    .B1(_0794_),
    .B2(\i2c_timeout[1] ),
    .C1(_1479_),
    .X(_1480_));
 sky130_fd_sc_hd__o221a_2 _3358_ (.A1(\i2c_timeout[3] ),
    .A2(_0792_),
    .B1(_0793_),
    .B2(\i2c_timeout[2] ),
    .C1(_1480_),
    .X(_1481_));
 sky130_fd_sc_hd__a221o_2 _3359_ (.A1(\i2c_timeout[4] ),
    .A2(_0791_),
    .B1(_0792_),
    .B2(\i2c_timeout[3] ),
    .C1(_1481_),
    .X(_1482_));
 sky130_fd_sc_hd__o221a_2 _3360_ (.A1(\i2c_timeout[5] ),
    .A2(_0790_),
    .B1(_0791_),
    .B2(\i2c_timeout[4] ),
    .C1(_1482_),
    .X(_1483_));
 sky130_fd_sc_hd__a221o_2 _3361_ (.A1(\i2c_timeout[6] ),
    .A2(_0789_),
    .B1(_0790_),
    .B2(\i2c_timeout[5] ),
    .C1(_1483_),
    .X(_1484_));
 sky130_fd_sc_hd__o221a_2 _3362_ (.A1(_0788_),
    .A2(\i2c_timeout[7] ),
    .B1(\i2c_timeout[6] ),
    .B2(_0789_),
    .C1(_1484_),
    .X(_1485_));
 sky130_fd_sc_hd__a21oi_2 _3363_ (.A1(_0788_),
    .A2(\i2c_timeout[7] ),
    .B1(_1485_),
    .Y(_1486_));
 sky130_fd_sc_hd__or4_2 _3364_ (.A(\u_i2c.wd[14] ),
    .B(\u_i2c.wd[15] ),
    .C(\u_i2c.wd[12] ),
    .D(\u_i2c.wd[13] ),
    .X(_1487_));
 sky130_fd_sc_hd__or4_2 _3365_ (.A(\u_i2c.wd[10] ),
    .B(\u_i2c.wd[11] ),
    .C(\u_i2c.wd[9] ),
    .D(\u_i2c.wd[8] ),
    .X(_1488_));
 sky130_fd_sc_hd__nor2_2 _3366_ (.A(_0825_),
    .B(_0868_),
    .Y(_1489_));
 sky130_fd_sc_hd__o31a_2 _3367_ (.A1(_1486_),
    .A2(_1487_),
    .A3(_1488_),
    .B1(_1489_),
    .X(_1490_));
 sky130_fd_sc_hd__o21a_2 _3368_ (.A1(net664),
    .A2(_1490_),
    .B1(_0894_),
    .X(_0141_));
 sky130_fd_sc_hd__nand2_2 _3369_ (.A(\wr_data[17] ),
    .B(_1254_),
    .Y(_1491_));
 sky130_fd_sc_hd__a2bb2o_2 _3370_ (.A1_N(_0745_),
    .A2_N(\r_alarm_high_warn[2] ),
    .B1(\ema_y[3] ),
    .B2(_0743_),
    .X(_1492_));
 sky130_fd_sc_hd__nor2_2 _3371_ (.A(_0743_),
    .B(\ema_y[3] ),
    .Y(_1493_));
 sky130_fd_sc_hd__a211o_2 _3372_ (.A1(\r_alarm_high_warn[2] ),
    .A2(_0745_),
    .B1(_1492_),
    .C1(_1493_),
    .X(_1494_));
 sky130_fd_sc_hd__a22o_2 _3373_ (.A1(\r_alarm_high_warn[1] ),
    .A2(_0746_),
    .B1(\r_alarm_high_warn[0] ),
    .B2(_0747_),
    .X(_1495_));
 sky130_fd_sc_hd__o21a_2 _3374_ (.A1(\r_alarm_high_warn[1] ),
    .A2(_0746_),
    .B1(_1495_),
    .X(_1496_));
 sky130_fd_sc_hd__or3_2 _3375_ (.A(\r_alarm_high_warn[2] ),
    .B(_0745_),
    .C(_1493_),
    .X(_1497_));
 sky130_fd_sc_hd__o221a_2 _3376_ (.A1(\r_alarm_high_warn[3] ),
    .A2(_0744_),
    .B1(_1494_),
    .B2(_1496_),
    .C1(_1497_),
    .X(_1498_));
 sky130_fd_sc_hd__a21o_2 _3377_ (.A1(\r_alarm_high_warn[4] ),
    .A2(net188),
    .B1(_1498_),
    .X(_1499_));
 sky130_fd_sc_hd__o221a_2 _3378_ (.A1(\r_alarm_high_warn[5] ),
    .A2(net189),
    .B1(\r_alarm_high_warn[4] ),
    .B2(net188),
    .C1(_1499_),
    .X(_1500_));
 sky130_fd_sc_hd__a221o_2 _3379_ (.A1(\r_alarm_high_warn[6] ),
    .A2(_0740_),
    .B1(\r_alarm_high_warn[5] ),
    .B2(net189),
    .C1(_1500_),
    .X(_1501_));
 sky130_fd_sc_hd__o221a_2 _3380_ (.A1(\r_alarm_high_warn[7] ),
    .A2(net190),
    .B1(\r_alarm_high_warn[6] ),
    .B2(_0740_),
    .C1(_1501_),
    .X(_1502_));
 sky130_fd_sc_hd__a221o_2 _3381_ (.A1(\r_alarm_high_warn[8] ),
    .A2(net191),
    .B1(\r_alarm_high_warn[7] ),
    .B2(net190),
    .C1(_1502_),
    .X(_1503_));
 sky130_fd_sc_hd__o221a_2 _3382_ (.A1(\r_alarm_high_warn[9] ),
    .A2(net192),
    .B1(\r_alarm_high_warn[8] ),
    .B2(net191),
    .C1(_1503_),
    .X(_1504_));
 sky130_fd_sc_hd__a221o_2 _3383_ (.A1(\r_alarm_high_warn[10] ),
    .A2(net193),
    .B1(\r_alarm_high_warn[9] ),
    .B2(net192),
    .C1(_1504_),
    .X(_1505_));
 sky130_fd_sc_hd__o221a_2 _3384_ (.A1(\r_alarm_high_warn[11] ),
    .A2(net194),
    .B1(\r_alarm_high_warn[10] ),
    .B2(net193),
    .C1(_1505_),
    .X(_1506_));
 sky130_fd_sc_hd__a2bb2o_2 _3385_ (.A1_N(net197),
    .A2_N(\r_alarm_high_warn[14] ),
    .B1(_0729_),
    .B2(\r_alarm_high_warn[15] ),
    .X(_1507_));
 sky130_fd_sc_hd__a2bb2o_2 _3386_ (.A1_N(_0729_),
    .A2_N(\r_alarm_high_warn[15] ),
    .B1(net197),
    .B2(\r_alarm_high_warn[14] ),
    .X(_1508_));
 sky130_fd_sc_hd__a211o_2 _3387_ (.A1(\r_alarm_high_warn[13] ),
    .A2(net196),
    .B1(_1507_),
    .C1(_1508_),
    .X(_1509_));
 sky130_fd_sc_hd__o22a_2 _3388_ (.A1(\r_alarm_high_warn[13] ),
    .A2(net196),
    .B1(\r_alarm_high_warn[12] ),
    .B2(net195),
    .X(_1510_));
 sky130_fd_sc_hd__o22a_2 _3389_ (.A1(_0732_),
    .A2(\ema_y[12] ),
    .B1(_0734_),
    .B2(\ema_y[11] ),
    .X(_1511_));
 sky130_fd_sc_hd__and4bb_2 _3390_ (.A_N(_1506_),
    .B_N(_1509_),
    .C(_1510_),
    .D(_1511_),
    .X(_1512_));
 sky130_fd_sc_hd__nor2_2 _3391_ (.A(_1509_),
    .B(_1510_),
    .Y(_1513_));
 sky130_fd_sc_hd__o32a_2 _3392_ (.A1(_1507_),
    .A2(_1512_),
    .A3(_1513_),
    .B1(\r_alarm_high_warn[15] ),
    .B2(_0729_),
    .X(_1514_));
 sky130_fd_sc_hd__and3_2 _3393_ (.A(\u_alarm.cnt_hi[2] ),
    .B(\u_alarm.cnt_hi[0] ),
    .C(\u_alarm.cnt_hi[1] ),
    .X(_1515_));
 sky130_fd_sc_hd__and2_2 _3394_ (.A(\u_alarm.cnt_hi[3] ),
    .B(_1515_),
    .X(_1516_));
 sky130_fd_sc_hd__and3_2 _3395_ (.A(\u_alarm.cnt_hi[4] ),
    .B(\u_alarm.cnt_hi[5] ),
    .C(_1516_),
    .X(_1517_));
 sky130_fd_sc_hd__nand2_2 _3396_ (.A(\u_alarm.cnt_hi[6] ),
    .B(_1517_),
    .Y(_1518_));
 sky130_fd_sc_hd__xor2_2 _3397_ (.A(\u_alarm.cnt_hi[7] ),
    .B(_1518_),
    .X(_1519_));
 sky130_fd_sc_hd__a21oi_2 _3398_ (.A1(\u_alarm.cnt_hi[0] ),
    .A2(\u_alarm.cnt_hi[1] ),
    .B1(\u_alarm.cnt_hi[2] ),
    .Y(_1520_));
 sky130_fd_sc_hd__or2_2 _3399_ (.A(_1515_),
    .B(_1520_),
    .X(_1521_));
 sky130_fd_sc_hd__xnor2_2 _3400_ (.A(\u_alarm.cnt_hi[0] ),
    .B(\u_alarm.cnt_hi[1] ),
    .Y(_1522_));
 sky130_fd_sc_hd__or4_2 _3401_ (.A(\r_alarm_cfg[9] ),
    .B(\r_alarm_cfg[11] ),
    .C(\r_alarm_cfg[10] ),
    .D(\r_alarm_cfg[13] ),
    .X(_1523_));
 sky130_fd_sc_hd__or4_2 _3402_ (.A(\r_alarm_cfg[12] ),
    .B(\r_alarm_cfg[15] ),
    .C(\r_alarm_cfg[14] ),
    .D(_1523_),
    .X(_1524_));
 sky130_fd_sc_hd__nand2b_2 _3403_ (.A_N(\r_alarm_cfg[8] ),
    .B(_1524_),
    .Y(_1525_));
 sky130_fd_sc_hd__a22o_2 _3404_ (.A1(\r_alarm_cfg[9] ),
    .A2(_1522_),
    .B1(_1525_),
    .B2(\u_alarm.cnt_hi[0] ),
    .X(_1526_));
 sky130_fd_sc_hd__o22a_2 _3405_ (.A1(\r_alarm_cfg[10] ),
    .A2(_1521_),
    .B1(_1522_),
    .B2(\r_alarm_cfg[9] ),
    .X(_1527_));
 sky130_fd_sc_hd__nor2_2 _3406_ (.A(\u_alarm.cnt_hi[3] ),
    .B(_1515_),
    .Y(_1528_));
 sky130_fd_sc_hd__or2_2 _3407_ (.A(_1516_),
    .B(_1528_),
    .X(_1529_));
 sky130_fd_sc_hd__a22o_2 _3408_ (.A1(\r_alarm_cfg[10] ),
    .A2(_1521_),
    .B1(_1529_),
    .B2(\r_alarm_cfg[11] ),
    .X(_1530_));
 sky130_fd_sc_hd__a21o_2 _3409_ (.A1(_1526_),
    .A2(_1527_),
    .B1(_1530_),
    .X(_1531_));
 sky130_fd_sc_hd__xnor2_2 _3410_ (.A(\u_alarm.cnt_hi[4] ),
    .B(_1516_),
    .Y(_1532_));
 sky130_fd_sc_hd__o221a_2 _3411_ (.A1(\r_alarm_cfg[11] ),
    .A2(_1529_),
    .B1(_1532_),
    .B2(\r_alarm_cfg[12] ),
    .C1(_1531_),
    .X(_1533_));
 sky130_fd_sc_hd__a21oi_2 _3412_ (.A1(\u_alarm.cnt_hi[4] ),
    .A2(_1516_),
    .B1(\u_alarm.cnt_hi[5] ),
    .Y(_1534_));
 sky130_fd_sc_hd__or2_2 _3413_ (.A(_1517_),
    .B(_1534_),
    .X(_1535_));
 sky130_fd_sc_hd__a221o_2 _3414_ (.A1(\r_alarm_cfg[12] ),
    .A2(_1532_),
    .B1(_1535_),
    .B2(\r_alarm_cfg[13] ),
    .C1(_1533_),
    .X(_1536_));
 sky130_fd_sc_hd__or2_2 _3415_ (.A(\u_alarm.cnt_hi[6] ),
    .B(_1517_),
    .X(_1537_));
 sky130_fd_sc_hd__nand2_2 _3416_ (.A(_1518_),
    .B(_1537_),
    .Y(_1538_));
 sky130_fd_sc_hd__o221a_2 _3417_ (.A1(\r_alarm_cfg[13] ),
    .A2(_1535_),
    .B1(_1538_),
    .B2(\r_alarm_cfg[14] ),
    .C1(_1536_),
    .X(_1539_));
 sky130_fd_sc_hd__a221o_2 _3418_ (.A1(\r_alarm_cfg[15] ),
    .A2(_1519_),
    .B1(_1538_),
    .B2(\r_alarm_cfg[14] ),
    .C1(_1539_),
    .X(_1540_));
 sky130_fd_sc_hd__o21ai_2 _3419_ (.A1(\r_alarm_cfg[15] ),
    .A2(_1519_),
    .B1(_1540_),
    .Y(_1541_));
 sky130_fd_sc_hd__inv_2 _3420_ (.A(_1541_),
    .Y(_1542_));
 sky130_fd_sc_hd__and2_2 _3421_ (.A(\r_ctrl[5] ),
    .B(alarm_valid),
    .X(_1543_));
 sky130_fd_sc_hd__nand2_2 _3422_ (.A(\r_ctrl[5] ),
    .B(alarm_valid),
    .Y(_1544_));
 sky130_fd_sc_hd__and4b_2 _3423_ (.A_N(net4),
    .B(_1514_),
    .C(_1541_),
    .D(_1543_),
    .X(_1545_));
 sky130_fd_sc_hd__a21o_2 _3424_ (.A1(net521),
    .A2(_1491_),
    .B1(_1545_),
    .X(_0138_));
 sky130_fd_sc_hd__nand2_2 _3425_ (.A(\wr_data[16] ),
    .B(_1254_),
    .Y(_1546_));
 sky130_fd_sc_hd__nor2_2 _3426_ (.A(net194),
    .B(\r_alarm_low_warn[11] ),
    .Y(_1547_));
 sky130_fd_sc_hd__a21oi_2 _3427_ (.A1(\ema_y[10] ),
    .A2(_0750_),
    .B1(_1547_),
    .Y(_1548_));
 sky130_fd_sc_hd__nand2_2 _3428_ (.A(net194),
    .B(\r_alarm_low_warn[11] ),
    .Y(_1549_));
 sky130_fd_sc_hd__o211a_2 _3429_ (.A1(\ema_y[10] ),
    .A2(_0750_),
    .B1(_1548_),
    .C1(_1549_),
    .X(_1550_));
 sky130_fd_sc_hd__a2bb2o_2 _3430_ (.A1_N(net192),
    .A2_N(\r_alarm_low_warn[9] ),
    .B1(_0751_),
    .B2(\ema_y[8] ),
    .X(_1551_));
 sky130_fd_sc_hd__nand2_2 _3431_ (.A(net192),
    .B(\r_alarm_low_warn[9] ),
    .Y(_1552_));
 sky130_fd_sc_hd__a31o_2 _3432_ (.A1(_1550_),
    .A2(_1551_),
    .A3(_1552_),
    .B1(_1547_),
    .X(_1553_));
 sky130_fd_sc_hd__a31o_2 _3433_ (.A1(\ema_y[10] ),
    .A2(_0750_),
    .A3(_1549_),
    .B1(_1553_),
    .X(_1554_));
 sky130_fd_sc_hd__nor2_2 _3434_ (.A(\ema_y[8] ),
    .B(_0751_),
    .Y(_1555_));
 sky130_fd_sc_hd__and4bb_2 _3435_ (.A_N(_1555_),
    .B_N(_1551_),
    .C(_1550_),
    .D(_1552_),
    .X(_1556_));
 sky130_fd_sc_hd__a22o_2 _3436_ (.A1(_0740_),
    .A2(\r_alarm_low_warn[6] ),
    .B1(\r_alarm_low_warn[5] ),
    .B2(net189),
    .X(_1557_));
 sky130_fd_sc_hd__o22a_2 _3437_ (.A1(net190),
    .A2(\r_alarm_low_warn[7] ),
    .B1(\r_alarm_low_warn[6] ),
    .B2(_0740_),
    .X(_1558_));
 sky130_fd_sc_hd__and2_2 _3438_ (.A(net190),
    .B(\r_alarm_low_warn[7] ),
    .X(_1559_));
 sky130_fd_sc_hd__o22a_2 _3439_ (.A1(net189),
    .A2(\r_alarm_low_warn[5] ),
    .B1(\r_alarm_low_warn[4] ),
    .B2(net188),
    .X(_1560_));
 sky130_fd_sc_hd__o21a_2 _3440_ (.A1(_1557_),
    .A2(_1560_),
    .B1(_1558_),
    .X(_1561_));
 sky130_fd_sc_hd__a21oi_2 _3441_ (.A1(net188),
    .A2(\r_alarm_low_warn[4] ),
    .B1(_1559_),
    .Y(_1562_));
 sky130_fd_sc_hd__and4b_2 _3442_ (.A_N(_1557_),
    .B(_1558_),
    .C(_1560_),
    .D(_1562_),
    .X(_1563_));
 sky130_fd_sc_hd__xor2_2 _3443_ (.A(\ema_y[2] ),
    .B(\r_alarm_low_warn[2] ),
    .X(_1564_));
 sky130_fd_sc_hd__xor2_2 _3444_ (.A(\ema_y[3] ),
    .B(\r_alarm_low_warn[3] ),
    .X(_1565_));
 sky130_fd_sc_hd__nor2_2 _3445_ (.A(_1564_),
    .B(_1565_),
    .Y(_1566_));
 sky130_fd_sc_hd__a22oi_2 _3446_ (.A1(_0747_),
    .A2(\r_alarm_low_warn[0] ),
    .B1(\r_alarm_low_warn[1] ),
    .B2(_0746_),
    .Y(_1567_));
 sky130_fd_sc_hd__nor2_2 _3447_ (.A(_0746_),
    .B(\r_alarm_low_warn[1] ),
    .Y(_1568_));
 sky130_fd_sc_hd__o21a_2 _3448_ (.A1(_1567_),
    .A2(_1568_),
    .B1(_1566_),
    .X(_1569_));
 sky130_fd_sc_hd__a21oi_2 _3449_ (.A1(_0744_),
    .A2(\r_alarm_low_warn[3] ),
    .B1(\r_alarm_low_warn[2] ),
    .Y(_1570_));
 sky130_fd_sc_hd__a221o_2 _3450_ (.A1(\ema_y[3] ),
    .A2(_0748_),
    .B1(_1570_),
    .B2(\ema_y[2] ),
    .C1(_1569_),
    .X(_1571_));
 sky130_fd_sc_hd__a2bb2o_2 _3451_ (.A1_N(_1559_),
    .A2_N(_1561_),
    .B1(_1563_),
    .B2(_1571_),
    .X(_1572_));
 sky130_fd_sc_hd__a21oi_2 _3452_ (.A1(_1556_),
    .A2(_1572_),
    .B1(_1554_),
    .Y(_1573_));
 sky130_fd_sc_hd__o22a_2 _3453_ (.A1(_0747_),
    .A2(\r_alarm_low_warn[0] ),
    .B1(\r_alarm_low_warn[1] ),
    .B2(_0746_),
    .X(_1574_));
 sky130_fd_sc_hd__and4_2 _3454_ (.A(_1556_),
    .B(_1566_),
    .C(_1567_),
    .D(_1574_),
    .X(_1575_));
 sky130_fd_sc_hd__a221o_2 _3455_ (.A1(net195),
    .A2(\r_alarm_low_warn[12] ),
    .B1(_1563_),
    .B2(_1575_),
    .C1(_1573_),
    .X(_1576_));
 sky130_fd_sc_hd__o221a_2 _3456_ (.A1(net196),
    .A2(\r_alarm_low_warn[13] ),
    .B1(\r_alarm_low_warn[12] ),
    .B2(net195),
    .C1(_1576_),
    .X(_1577_));
 sky130_fd_sc_hd__a221o_2 _3457_ (.A1(net197),
    .A2(\r_alarm_low_warn[14] ),
    .B1(\r_alarm_low_warn[13] ),
    .B2(net196),
    .C1(_1577_),
    .X(_1578_));
 sky130_fd_sc_hd__o221a_2 _3458_ (.A1(net206),
    .A2(_0749_),
    .B1(\r_alarm_low_warn[14] ),
    .B2(net197),
    .C1(_1578_),
    .X(_1579_));
 sky130_fd_sc_hd__a21oi_2 _3459_ (.A1(net206),
    .A2(_0749_),
    .B1(_1579_),
    .Y(_1580_));
 sky130_fd_sc_hd__nand2_2 _3460_ (.A(\u_alarm.cnt_lo[0] ),
    .B(\u_alarm.cnt_lo[1] ),
    .Y(_1581_));
 sky130_fd_sc_hd__and4_2 _3461_ (.A(\u_alarm.cnt_lo[3] ),
    .B(\u_alarm.cnt_lo[2] ),
    .C(\u_alarm.cnt_lo[0] ),
    .D(\u_alarm.cnt_lo[1] ),
    .X(_1582_));
 sky130_fd_sc_hd__and3_2 _3462_ (.A(\u_alarm.cnt_lo[5] ),
    .B(\u_alarm.cnt_lo[4] ),
    .C(_1582_),
    .X(_1583_));
 sky130_fd_sc_hd__nand2_2 _3463_ (.A(\u_alarm.cnt_lo[6] ),
    .B(_1583_),
    .Y(_1584_));
 sky130_fd_sc_hd__xor2_2 _3464_ (.A(\u_alarm.cnt_lo[7] ),
    .B(_1584_),
    .X(_1585_));
 sky130_fd_sc_hd__inv_2 _3465_ (.A(_1585_),
    .Y(_1586_));
 sky130_fd_sc_hd__xor2_2 _3466_ (.A(\u_alarm.cnt_lo[2] ),
    .B(_1581_),
    .X(_1587_));
 sky130_fd_sc_hd__inv_2 _3467_ (.A(_1587_),
    .Y(_1588_));
 sky130_fd_sc_hd__or2_2 _3468_ (.A(\u_alarm.cnt_lo[0] ),
    .B(\u_alarm.cnt_lo[1] ),
    .X(_1589_));
 sky130_fd_sc_hd__o211a_2 _3469_ (.A1(\r_alarm_cfg[9] ),
    .A2(\u_alarm.cnt_lo[1] ),
    .B1(_1525_),
    .C1(\u_alarm.cnt_lo[0] ),
    .X(_1590_));
 sky130_fd_sc_hd__a21boi_2 _3470_ (.A1(_1581_),
    .A2(_1589_),
    .B1_N(\r_alarm_cfg[9] ),
    .Y(_1591_));
 sky130_fd_sc_hd__o22a_2 _3471_ (.A1(\r_alarm_cfg[10] ),
    .A2(_1587_),
    .B1(_1590_),
    .B2(_1591_),
    .X(_1592_));
 sky130_fd_sc_hd__a31o_2 _3472_ (.A1(\u_alarm.cnt_lo[2] ),
    .A2(\u_alarm.cnt_lo[0] ),
    .A3(\u_alarm.cnt_lo[1] ),
    .B1(\u_alarm.cnt_lo[3] ),
    .X(_1593_));
 sky130_fd_sc_hd__nand2b_2 _3473_ (.A_N(_1582_),
    .B(_1593_),
    .Y(_1594_));
 sky130_fd_sc_hd__inv_2 _3474_ (.A(_1594_),
    .Y(_1595_));
 sky130_fd_sc_hd__a22o_2 _3475_ (.A1(\r_alarm_cfg[10] ),
    .A2(_1587_),
    .B1(_1594_),
    .B2(\r_alarm_cfg[11] ),
    .X(_1596_));
 sky130_fd_sc_hd__xnor2_2 _3476_ (.A(\u_alarm.cnt_lo[4] ),
    .B(_1582_),
    .Y(_1597_));
 sky130_fd_sc_hd__inv_2 _3477_ (.A(_1597_),
    .Y(_1598_));
 sky130_fd_sc_hd__a211o_2 _3478_ (.A1(\r_alarm_cfg[12] ),
    .A2(_1597_),
    .B1(_1596_),
    .C1(_1592_),
    .X(_1599_));
 sky130_fd_sc_hd__and2b_2 _3479_ (.A_N(\u_alarm.cnt_lo[4] ),
    .B(\r_alarm_cfg[12] ),
    .X(_1600_));
 sky130_fd_sc_hd__o32a_2 _3480_ (.A1(\r_alarm_cfg[11] ),
    .A2(_1594_),
    .A3(_1600_),
    .B1(_1597_),
    .B2(\r_alarm_cfg[12] ),
    .X(_1601_));
 sky130_fd_sc_hd__a21oi_2 _3481_ (.A1(\u_alarm.cnt_lo[4] ),
    .A2(_1582_),
    .B1(\u_alarm.cnt_lo[5] ),
    .Y(_1602_));
 sky130_fd_sc_hd__or2_2 _3482_ (.A(_1583_),
    .B(_1602_),
    .X(_1603_));
 sky130_fd_sc_hd__inv_2 _3483_ (.A(_1603_),
    .Y(_1604_));
 sky130_fd_sc_hd__o211a_2 _3484_ (.A1(\r_alarm_cfg[13] ),
    .A2(_1603_),
    .B1(_1601_),
    .C1(_1599_),
    .X(_1605_));
 sky130_fd_sc_hd__or2_2 _3485_ (.A(\u_alarm.cnt_lo[6] ),
    .B(_1583_),
    .X(_1606_));
 sky130_fd_sc_hd__nand2_2 _3486_ (.A(_1584_),
    .B(_1606_),
    .Y(_1607_));
 sky130_fd_sc_hd__a221o_2 _3487_ (.A1(\r_alarm_cfg[13] ),
    .A2(_1603_),
    .B1(_1607_),
    .B2(\r_alarm_cfg[14] ),
    .C1(_1605_),
    .X(_1608_));
 sky130_fd_sc_hd__o221a_2 _3488_ (.A1(\r_alarm_cfg[15] ),
    .A2(_1585_),
    .B1(_1607_),
    .B2(\r_alarm_cfg[14] ),
    .C1(_1608_),
    .X(_1609_));
 sky130_fd_sc_hd__a21oi_2 _3489_ (.A1(\r_alarm_cfg[15] ),
    .A2(_1585_),
    .B1(_1609_),
    .Y(_1610_));
 sky130_fd_sc_hd__and4bb_2 _3490_ (.A_N(net5),
    .B_N(_1580_),
    .C(_1610_),
    .D(_1543_),
    .X(_1611_));
 sky130_fd_sc_hd__a21o_2 _3491_ (.A1(net478),
    .A2(_1546_),
    .B1(_1611_),
    .X(_0139_));
 sky130_fd_sc_hd__nor2_2 _3492_ (.A(net482),
    .B(_0893_),
    .Y(_0688_));
 sky130_fd_sc_hd__or2_2 _3493_ (.A(\u_i2c.t[0] ),
    .B(\u_i2c.t[1] ),
    .X(_1612_));
 sky130_fd_sc_hd__and3_2 _3494_ (.A(_0860_),
    .B(_0894_),
    .C(_1612_),
    .X(_0695_));
 sky130_fd_sc_hd__nor2_2 _3495_ (.A(net98),
    .B(net165),
    .Y(_1613_));
 sky130_fd_sc_hd__and3_2 _3496_ (.A(\u_i2c.t[0] ),
    .B(\u_i2c.t[1] ),
    .C(\u_i2c.t[2] ),
    .X(_1614_));
 sky130_fd_sc_hd__a21o_2 _3497_ (.A1(\u_i2c.t[0] ),
    .A2(\u_i2c.t[1] ),
    .B1(\u_i2c.t[2] ),
    .X(_1615_));
 sky130_fd_sc_hd__and3b_2 _3498_ (.A_N(_1614_),
    .B(_1615_),
    .C(_1613_),
    .X(_0696_));
 sky130_fd_sc_hd__and2_2 _3499_ (.A(\u_i2c.t[3] ),
    .B(_1614_),
    .X(_1616_));
 sky130_fd_sc_hd__o21ai_2 _3500_ (.A1(\u_i2c.t[3] ),
    .A2(_1614_),
    .B1(_0894_),
    .Y(_1617_));
 sky130_fd_sc_hd__nor2_2 _3501_ (.A(_1616_),
    .B(_1617_),
    .Y(_0697_));
 sky130_fd_sc_hd__o21ai_2 _3502_ (.A1(net652),
    .A2(_1616_),
    .B1(_1613_),
    .Y(_1618_));
 sky130_fd_sc_hd__a21oi_2 _3503_ (.A1(net652),
    .A2(_1616_),
    .B1(_1618_),
    .Y(_0698_));
 sky130_fd_sc_hd__nand3_2 _3504_ (.A(\u_i2c.t[5] ),
    .B(\u_i2c.t[4] ),
    .C(_1616_),
    .Y(_1619_));
 sky130_fd_sc_hd__a31o_2 _3505_ (.A1(\u_i2c.t[3] ),
    .A2(\u_i2c.t[4] ),
    .A3(_1614_),
    .B1(\u_i2c.t[5] ),
    .X(_1620_));
 sky130_fd_sc_hd__and3_2 _3506_ (.A(_1613_),
    .B(_1619_),
    .C(_1620_),
    .X(_0699_));
 sky130_fd_sc_hd__and3_2 _3507_ (.A(\u_i2c.t[3] ),
    .B(_0856_),
    .C(_1614_),
    .X(_1621_));
 sky130_fd_sc_hd__a2111oi_2 _3508_ (.A1(_0764_),
    .A2(_1619_),
    .B1(_1621_),
    .C1(net99),
    .D1(_0893_),
    .Y(_0700_));
 sky130_fd_sc_hd__and2_2 _3509_ (.A(\u_i2c.t[7] ),
    .B(_1621_),
    .X(_1622_));
 sky130_fd_sc_hd__o21ai_2 _3510_ (.A1(net965),
    .A2(_1621_),
    .B1(_1613_),
    .Y(_1623_));
 sky130_fd_sc_hd__nor2_2 _3511_ (.A(_1622_),
    .B(_1623_),
    .Y(_0701_));
 sky130_fd_sc_hd__and3_2 _3512_ (.A(\u_i2c.t[7] ),
    .B(\u_i2c.t[8] ),
    .C(_1621_),
    .X(_1624_));
 sky130_fd_sc_hd__o21ai_2 _3513_ (.A1(net841),
    .A2(_1622_),
    .B1(_1613_),
    .Y(_1625_));
 sky130_fd_sc_hd__nor2_2 _3514_ (.A(_1624_),
    .B(_1625_),
    .Y(_0702_));
 sky130_fd_sc_hd__and2_2 _3515_ (.A(\u_i2c.t[9] ),
    .B(_1624_),
    .X(_1626_));
 sky130_fd_sc_hd__o21ai_2 _3516_ (.A1(net857),
    .A2(_1624_),
    .B1(_0894_),
    .Y(_1627_));
 sky130_fd_sc_hd__nor2_2 _3517_ (.A(_1626_),
    .B(_1627_),
    .Y(_0703_));
 sky130_fd_sc_hd__a21oi_2 _3518_ (.A1(\u_i2c.t[10] ),
    .A2(_1626_),
    .B1(net165),
    .Y(_1628_));
 sky130_fd_sc_hd__o21a_2 _3519_ (.A1(net952),
    .A2(_1626_),
    .B1(_1628_),
    .X(_0689_));
 sky130_fd_sc_hd__a21oi_2 _3520_ (.A1(\u_i2c.t[10] ),
    .A2(_1626_),
    .B1(\u_i2c.t[11] ),
    .Y(_1629_));
 sky130_fd_sc_hd__and3_2 _3521_ (.A(\u_i2c.t[10] ),
    .B(\u_i2c.t[11] ),
    .C(_1626_),
    .X(_1630_));
 sky130_fd_sc_hd__nor3_2 _3522_ (.A(net165),
    .B(_1629_),
    .C(_1630_),
    .Y(_0690_));
 sky130_fd_sc_hd__and2_2 _3523_ (.A(\u_i2c.t[12] ),
    .B(_1630_),
    .X(_1631_));
 sky130_fd_sc_hd__o21ai_2 _3524_ (.A1(net773),
    .A2(_1630_),
    .B1(_0894_),
    .Y(_1632_));
 sky130_fd_sc_hd__nor2_2 _3525_ (.A(_1631_),
    .B(_1632_),
    .Y(_0691_));
 sky130_fd_sc_hd__a21oi_2 _3526_ (.A1(\u_i2c.t[13] ),
    .A2(_1631_),
    .B1(net165),
    .Y(_1633_));
 sky130_fd_sc_hd__o21a_2 _3527_ (.A1(net880),
    .A2(_1631_),
    .B1(_1633_),
    .X(_0692_));
 sky130_fd_sc_hd__a21oi_2 _3528_ (.A1(\u_i2c.t[13] ),
    .A2(_1631_),
    .B1(net928),
    .Y(_1634_));
 sky130_fd_sc_hd__and3_2 _3529_ (.A(\u_i2c.t[13] ),
    .B(\u_i2c.t[14] ),
    .C(_1631_),
    .X(_1635_));
 sky130_fd_sc_hd__nor3_2 _3530_ (.A(net165),
    .B(_1634_),
    .C(_1635_),
    .Y(_0693_));
 sky130_fd_sc_hd__a21oi_2 _3531_ (.A1(net741),
    .A2(_1635_),
    .B1(net165),
    .Y(_1636_));
 sky130_fd_sc_hd__o21a_2 _3532_ (.A1(net741),
    .A2(_1635_),
    .B1(_1636_),
    .X(_0694_));
 sky130_fd_sc_hd__and3_2 _3533_ (.A(\u_i2c.wd[0] ),
    .B(_0826_),
    .C(net98),
    .X(_1637_));
 sky130_fd_sc_hd__or2_2 _3534_ (.A(\u_i2c.wd[0] ),
    .B(_1489_),
    .X(_1638_));
 sky130_fd_sc_hd__and3b_2 _3535_ (.A_N(_1637_),
    .B(_1638_),
    .C(net29),
    .X(_0704_));
 sky130_fd_sc_hd__and2_2 _3536_ (.A(\u_i2c.wd[1] ),
    .B(_1637_),
    .X(_1639_));
 sky130_fd_sc_hd__o21ai_2 _3537_ (.A1(net941),
    .A2(_1637_),
    .B1(net29),
    .Y(_1640_));
 sky130_fd_sc_hd__nor2_2 _3538_ (.A(_1639_),
    .B(_1640_),
    .Y(_0711_));
 sky130_fd_sc_hd__o21ai_2 _3539_ (.A1(net670),
    .A2(_1639_),
    .B1(net29),
    .Y(_1641_));
 sky130_fd_sc_hd__a21oi_2 _3540_ (.A1(net670),
    .A2(_1639_),
    .B1(_1641_),
    .Y(_0712_));
 sky130_fd_sc_hd__and3_2 _3541_ (.A(\u_i2c.wd[3] ),
    .B(\u_i2c.wd[2] ),
    .C(_1639_),
    .X(_1642_));
 sky130_fd_sc_hd__a31o_2 _3542_ (.A1(\u_i2c.wd[2] ),
    .A2(\u_i2c.wd[1] ),
    .A3(_1637_),
    .B1(\u_i2c.wd[3] ),
    .X(_1643_));
 sky130_fd_sc_hd__and3b_2 _3543_ (.A_N(_1642_),
    .B(_1643_),
    .C(net29),
    .X(_0713_));
 sky130_fd_sc_hd__and2_2 _3544_ (.A(\u_i2c.wd[4] ),
    .B(_1642_),
    .X(_1644_));
 sky130_fd_sc_hd__o21ai_2 _3545_ (.A1(net888),
    .A2(_1642_),
    .B1(net29),
    .Y(_1645_));
 sky130_fd_sc_hd__nor2_2 _3546_ (.A(_1644_),
    .B(_1645_),
    .Y(_0714_));
 sky130_fd_sc_hd__o21ai_2 _3547_ (.A1(net673),
    .A2(_1644_),
    .B1(net29),
    .Y(_1646_));
 sky130_fd_sc_hd__a21oi_2 _3548_ (.A1(net673),
    .A2(_1644_),
    .B1(_1646_),
    .Y(_0715_));
 sky130_fd_sc_hd__and3_2 _3549_ (.A(\u_i2c.wd[6] ),
    .B(\u_i2c.wd[5] ),
    .C(_1644_),
    .X(_1647_));
 sky130_fd_sc_hd__a31o_2 _3550_ (.A1(\u_i2c.wd[5] ),
    .A2(\u_i2c.wd[4] ),
    .A3(_1642_),
    .B1(\u_i2c.wd[6] ),
    .X(_1648_));
 sky130_fd_sc_hd__and3b_2 _3551_ (.A_N(_1647_),
    .B(_1648_),
    .C(net29),
    .X(_0716_));
 sky130_fd_sc_hd__and2_2 _3552_ (.A(\u_i2c.wd[7] ),
    .B(_1647_),
    .X(_1649_));
 sky130_fd_sc_hd__nor2_2 _3553_ (.A(_0899_),
    .B(_1649_),
    .Y(_1650_));
 sky130_fd_sc_hd__o21a_2 _3554_ (.A1(net797),
    .A2(_1647_),
    .B1(_1650_),
    .X(_0717_));
 sky130_fd_sc_hd__a21oi_2 _3555_ (.A1(net842),
    .A2(_1649_),
    .B1(_0899_),
    .Y(_1651_));
 sky130_fd_sc_hd__o21a_2 _3556_ (.A1(net842),
    .A2(_1649_),
    .B1(_1651_),
    .X(_0718_));
 sky130_fd_sc_hd__a31o_2 _3557_ (.A1(\u_i2c.wd[8] ),
    .A2(\u_i2c.wd[7] ),
    .A3(_1647_),
    .B1(\u_i2c.wd[9] ),
    .X(_1652_));
 sky130_fd_sc_hd__and3_2 _3558_ (.A(\u_i2c.wd[9] ),
    .B(\u_i2c.wd[8] ),
    .C(_1649_),
    .X(_1653_));
 sky130_fd_sc_hd__and3b_2 _3559_ (.A_N(_1653_),
    .B(net29),
    .C(_1652_),
    .X(_0719_));
 sky130_fd_sc_hd__and2_2 _3560_ (.A(\u_i2c.wd[10] ),
    .B(_1653_),
    .X(_1654_));
 sky130_fd_sc_hd__o21ai_2 _3561_ (.A1(net814),
    .A2(_1653_),
    .B1(net29),
    .Y(_1655_));
 sky130_fd_sc_hd__nor2_2 _3562_ (.A(_1654_),
    .B(_1655_),
    .Y(_0705_));
 sky130_fd_sc_hd__a21oi_2 _3563_ (.A1(net846),
    .A2(_1654_),
    .B1(_0899_),
    .Y(_1656_));
 sky130_fd_sc_hd__o21a_2 _3564_ (.A1(net846),
    .A2(_1654_),
    .B1(_1656_),
    .X(_0706_));
 sky130_fd_sc_hd__a31o_2 _3565_ (.A1(\u_i2c.wd[10] ),
    .A2(\u_i2c.wd[11] ),
    .A3(_1653_),
    .B1(\u_i2c.wd[12] ),
    .X(_1657_));
 sky130_fd_sc_hd__and3_2 _3566_ (.A(\u_i2c.wd[12] ),
    .B(\u_i2c.wd[11] ),
    .C(_1654_),
    .X(_1658_));
 sky130_fd_sc_hd__and3b_2 _3567_ (.A_N(_1658_),
    .B(net29),
    .C(_1657_),
    .X(_0707_));
 sky130_fd_sc_hd__and2_2 _3568_ (.A(\u_i2c.wd[13] ),
    .B(_1658_),
    .X(_1659_));
 sky130_fd_sc_hd__o21ai_2 _3569_ (.A1(net791),
    .A2(_1658_),
    .B1(net30),
    .Y(_1660_));
 sky130_fd_sc_hd__nor2_2 _3570_ (.A(_1659_),
    .B(_1660_),
    .Y(_0708_));
 sky130_fd_sc_hd__and3_2 _3571_ (.A(\u_i2c.wd[14] ),
    .B(\u_i2c.wd[13] ),
    .C(_1658_),
    .X(_1661_));
 sky130_fd_sc_hd__nor2_2 _3572_ (.A(_0899_),
    .B(_1661_),
    .Y(_1662_));
 sky130_fd_sc_hd__o21a_2 _3573_ (.A1(net669),
    .A2(_1659_),
    .B1(_1662_),
    .X(_0709_));
 sky130_fd_sc_hd__a21oi_2 _3574_ (.A1(net743),
    .A2(_1661_),
    .B1(_0899_),
    .Y(_1663_));
 sky130_fd_sc_hd__o21a_2 _3575_ (.A1(net743),
    .A2(_1661_),
    .B1(_1663_),
    .X(_0710_));
 sky130_fd_sc_hd__nor2_2 _3576_ (.A(_0852_),
    .B(_0873_),
    .Y(_1664_));
 sky130_fd_sc_hd__or2_2 _3577_ (.A(\u_i2c.state[2] ),
    .B(_1490_),
    .X(_1665_));
 sky130_fd_sc_hd__nand2_2 _3578_ (.A(\u_i2c.bit_idx[0] ),
    .B(\u_i2c.bit_idx[1] ),
    .Y(_1666_));
 sky130_fd_sc_hd__nand3_2 _3579_ (.A(\u_i2c.bit_idx[0] ),
    .B(\u_i2c.bit_idx[1] ),
    .C(\u_i2c.bit_idx[2] ),
    .Y(_1667_));
 sky130_fd_sc_hd__or2_2 _3580_ (.A(\u_i2c.bit_idx[3] ),
    .B(_1667_),
    .X(_1668_));
 sky130_fd_sc_hd__nor2_2 _3581_ (.A(_0863_),
    .B(_1668_),
    .Y(_1669_));
 sky130_fd_sc_hd__o21ai_2 _3582_ (.A1(_1665_),
    .A2(_1669_),
    .B1(_1664_),
    .Y(_1670_));
 sky130_fd_sc_hd__or3_2 _3583_ (.A(\u_i2c.state[0] ),
    .B(\u_i2c.state[1] ),
    .C(_0872_),
    .X(_1671_));
 sky130_fd_sc_hd__o21ai_2 _3584_ (.A1(_0852_),
    .A2(_0876_),
    .B1(_1671_),
    .Y(_1672_));
 sky130_fd_sc_hd__nand2_2 _3585_ (.A(_0863_),
    .B(_1672_),
    .Y(_1673_));
 sky130_fd_sc_hd__or2_2 _3586_ (.A(_1665_),
    .B(_1673_),
    .X(_1674_));
 sky130_fd_sc_hd__nor2_2 _3587_ (.A(_0872_),
    .B(_0876_),
    .Y(_1675_));
 sky130_fd_sc_hd__inv_2 _3588_ (.A(_1675_),
    .Y(_1676_));
 sky130_fd_sc_hd__or2_2 _3589_ (.A(_0853_),
    .B(_0872_),
    .X(_1677_));
 sky130_fd_sc_hd__mux2_1 _3590_ (.A0(_0875_),
    .A1(_1677_),
    .S(_0863_),
    .X(_1678_));
 sky130_fd_sc_hd__nor2_2 _3591_ (.A(net166),
    .B(_0893_),
    .Y(_1679_));
 sky130_fd_sc_hd__nor2_2 _3592_ (.A(\u_i2c.byte_step[0] ),
    .B(\u_i2c.byte_step[3] ),
    .Y(_1680_));
 sky130_fd_sc_hd__or4_2 _3593_ (.A(\u_i2c.byte_step[2] ),
    .B(\u_i2c.ack_bit ),
    .C(_0863_),
    .D(_1680_),
    .X(_1681_));
 sky130_fd_sc_hd__o2bb2a_2 _3594_ (.A1_N(_0854_),
    .A2_N(_1681_),
    .B1(_1676_),
    .B2(_1669_),
    .X(_1682_));
 sky130_fd_sc_hd__and4_2 _3595_ (.A(_1670_),
    .B(_1678_),
    .C(_1679_),
    .D(_1682_),
    .X(_1683_));
 sky130_fd_sc_hd__a21oi_2 _3596_ (.A1(_1674_),
    .A2(_1683_),
    .B1(net414),
    .Y(_0720_));
 sky130_fd_sc_hd__nand2b_2 _3597_ (.A_N(_1490_),
    .B(_1668_),
    .Y(_1684_));
 sky130_fd_sc_hd__nand2_2 _3598_ (.A(\u_i2c.ack_bit ),
    .B(_0889_),
    .Y(_1685_));
 sky130_fd_sc_hd__nor2_2 _3599_ (.A(\u_i2c.byte_step[2] ),
    .B(\u_i2c.byte_step[3] ),
    .Y(_1686_));
 sky130_fd_sc_hd__o311a_2 _3600_ (.A1(\u_i2c.byte_step[0] ),
    .A2(\u_i2c.ack_bit ),
    .A3(_1686_),
    .B1(_1685_),
    .C1(_0854_),
    .X(_1687_));
 sky130_fd_sc_hd__nand2_2 _3601_ (.A(net99),
    .B(_1672_),
    .Y(_1688_));
 sky130_fd_sc_hd__o31a_2 _3602_ (.A1(\u_i2c.state[3] ),
    .A2(_0853_),
    .A3(net99),
    .B1(_1688_),
    .X(_1689_));
 sky130_fd_sc_hd__a21oi_2 _3603_ (.A1(\u_i2c.byte_step[4] ),
    .A2(net99),
    .B1(_0875_),
    .Y(_1690_));
 sky130_fd_sc_hd__or4b_2 _3604_ (.A(_1664_),
    .B(_1690_),
    .C(_1687_),
    .D_N(_1689_),
    .X(_1691_));
 sky130_fd_sc_hd__a31o_2 _3605_ (.A1(net100),
    .A2(_1675_),
    .A3(_1684_),
    .B1(_1691_),
    .X(_0721_));
 sky130_fd_sc_hd__o21ba_2 _3606_ (.A1(_0863_),
    .A2(_0877_),
    .B1_N(_0872_),
    .X(_1692_));
 sky130_fd_sc_hd__or3b_2 _3607_ (.A(_0762_),
    .B(\u_i2c.ack_bit ),
    .C_N(_1686_),
    .X(_1693_));
 sky130_fd_sc_hd__a31o_2 _3608_ (.A1(_0864_),
    .A2(_1685_),
    .A3(_1693_),
    .B1(_1692_),
    .X(_1694_));
 sky130_fd_sc_hd__a31o_2 _3609_ (.A1(_1664_),
    .A2(_1665_),
    .A3(_1668_),
    .B1(_1694_),
    .X(_0722_));
 sky130_fd_sc_hd__nor2_2 _3610_ (.A(_0863_),
    .B(_1677_),
    .Y(_0723_));
 sky130_fd_sc_hd__or4_2 _3611_ (.A(\u_i2c.t[8] ),
    .B(\u_i2c.t[9] ),
    .C(\u_i2c.t[10] ),
    .D(\u_i2c.t[11] ),
    .X(_1695_));
 sky130_fd_sc_hd__or2_2 _3612_ (.A(_0858_),
    .B(_1695_),
    .X(_1696_));
 sky130_fd_sc_hd__or2_2 _3613_ (.A(\u_i2c.t[1] ),
    .B(\u_i2c.t[2] ),
    .X(_1697_));
 sky130_fd_sc_hd__a41o_2 _3614_ (.A1(\u_i2c.t[3] ),
    .A2(\u_i2c.t[7] ),
    .A3(_0856_),
    .A4(_1697_),
    .B1(_1696_),
    .X(_1698_));
 sky130_fd_sc_hd__nor2_2 _3615_ (.A(_1677_),
    .B(_1698_),
    .Y(_1699_));
 sky130_fd_sc_hd__a22o_2 _3616_ (.A1(_0795_),
    .A2(_1664_),
    .B1(_1672_),
    .B2(_1698_),
    .X(_1700_));
 sky130_fd_sc_hd__a211o_2 _3617_ (.A1(\u_i2c.byte_step[4] ),
    .A2(_0874_),
    .B1(_1699_),
    .C1(_1700_),
    .X(net7));
 sky130_fd_sc_hd__nor2_2 _3618_ (.A(_1664_),
    .B(net164),
    .Y(_1701_));
 sky130_fd_sc_hd__or2_2 _3619_ (.A(_1664_),
    .B(net164),
    .X(_1702_));
 sky130_fd_sc_hd__and3_2 _3620_ (.A(_0855_),
    .B(_0875_),
    .C(_1701_),
    .X(_1703_));
 sky130_fd_sc_hd__a41o_2 _3621_ (.A1(\u_i2c.t[3] ),
    .A2(\u_i2c.t[2] ),
    .A3(_0856_),
    .A4(_1612_),
    .B1(_1696_),
    .X(_1704_));
 sky130_fd_sc_hd__o22a_2 _3622_ (.A1(_1698_),
    .A2(_1703_),
    .B1(_1704_),
    .B2(\u_i2c.t[7] ),
    .X(_1705_));
 sky130_fd_sc_hd__a21oi_2 _3623_ (.A1(_1671_),
    .A2(_1703_),
    .B1(_1705_),
    .Y(net6));
 sky130_fd_sc_hd__nor3_2 _3624_ (.A(\u_tx.cnt[15] ),
    .B(_0766_),
    .C(_0837_),
    .Y(_1706_));
 sky130_fd_sc_hd__inv_2 _3625_ (.A(net32),
    .Y(_1707_));
 sky130_fd_sc_hd__nor2_2 _3626_ (.A(_0827_),
    .B(net32),
    .Y(_1708_));
 sky130_fd_sc_hd__a22o_2 _3627_ (.A1(net709),
    .A2(net32),
    .B1(_1708_),
    .B2(\u_tx.shreg[0] ),
    .X(_0142_));
 sky130_fd_sc_hd__mux2_1 _3628_ (.A0(net384),
    .A1(\u_tx.shreg[2] ),
    .S(net200),
    .X(_1709_));
 sky130_fd_sc_hd__mux2_1 _3629_ (.A0(_1709_),
    .A1(\u_tx.shreg[1] ),
    .S(_1708_),
    .X(_0143_));
 sky130_fd_sc_hd__mux2_1 _3630_ (.A0(net371),
    .A1(\u_tx.shreg[3] ),
    .S(net200),
    .X(_1710_));
 sky130_fd_sc_hd__mux2_1 _3631_ (.A0(_1710_),
    .A1(\u_tx.shreg[2] ),
    .S(_1708_),
    .X(_0144_));
 sky130_fd_sc_hd__mux2_1 _3632_ (.A0(net363),
    .A1(\u_tx.shreg[4] ),
    .S(net200),
    .X(_1711_));
 sky130_fd_sc_hd__mux2_1 _3633_ (.A0(_1711_),
    .A1(\u_tx.shreg[3] ),
    .S(_1708_),
    .X(_0145_));
 sky130_fd_sc_hd__mux2_1 _3634_ (.A0(net383),
    .A1(\u_tx.shreg[5] ),
    .S(net200),
    .X(_1712_));
 sky130_fd_sc_hd__mux2_1 _3635_ (.A0(_1712_),
    .A1(\u_tx.shreg[4] ),
    .S(_1708_),
    .X(_0146_));
 sky130_fd_sc_hd__mux2_1 _3636_ (.A0(net389),
    .A1(\u_tx.shreg[6] ),
    .S(net200),
    .X(_1713_));
 sky130_fd_sc_hd__mux2_1 _3637_ (.A0(_1713_),
    .A1(\u_tx.shreg[5] ),
    .S(_1708_),
    .X(_0147_));
 sky130_fd_sc_hd__mux2_1 _3638_ (.A0(net368),
    .A1(\u_tx.shreg[7] ),
    .S(net200),
    .X(_1714_));
 sky130_fd_sc_hd__mux2_1 _3639_ (.A0(_1714_),
    .A1(\u_tx.shreg[6] ),
    .S(_1708_),
    .X(_0148_));
 sky130_fd_sc_hd__mux2_1 _3640_ (.A0(net364),
    .A1(\u_tx.shreg[8] ),
    .S(net200),
    .X(_1715_));
 sky130_fd_sc_hd__mux2_1 _3641_ (.A0(_1715_),
    .A1(\u_tx.shreg[7] ),
    .S(_1708_),
    .X(_0149_));
 sky130_fd_sc_hd__mux2_1 _3642_ (.A0(\u_tx.shreg[8] ),
    .A1(net366),
    .S(_0827_),
    .X(_1716_));
 sky130_fd_sc_hd__or2_2 _3643_ (.A(net32),
    .B(_1716_),
    .X(_0150_));
 sky130_fd_sc_hd__a22o_2 _3644_ (.A1(net718),
    .A2(net86),
    .B1(net64),
    .B2(net761),
    .X(_0151_));
 sky130_fd_sc_hd__a22o_2 _3645_ (.A1(net623),
    .A2(net86),
    .B1(net64),
    .B2(net684),
    .X(_0152_));
 sky130_fd_sc_hd__a22o_2 _3646_ (.A1(net675),
    .A2(net86),
    .B1(net64),
    .B2(\r_temp_raw[6] ),
    .X(_0153_));
 sky130_fd_sc_hd__a22o_2 _3647_ (.A1(net602),
    .A2(net86),
    .B1(net64),
    .B2(net665),
    .X(_0154_));
 sky130_fd_sc_hd__a22o_2 _3648_ (.A1(net465),
    .A2(net86),
    .B1(net64),
    .B2(net621),
    .X(_0155_));
 sky130_fd_sc_hd__a22o_2 _3649_ (.A1(\i2c_temp_word[9] ),
    .A2(net85),
    .B1(net63),
    .B2(net476),
    .X(_0156_));
 sky130_fd_sc_hd__a22o_2 _3650_ (.A1(net728),
    .A2(net86),
    .B1(net64),
    .B2(net769),
    .X(_0157_));
 sky130_fd_sc_hd__a22o_2 _3651_ (.A1(\i2c_temp_word[11] ),
    .A2(net85),
    .B1(net63),
    .B2(net475),
    .X(_0158_));
 sky130_fd_sc_hd__a22o_2 _3652_ (.A1(\i2c_temp_word[12] ),
    .A2(net85),
    .B1(net63),
    .B2(net474),
    .X(_0159_));
 sky130_fd_sc_hd__a22o_2 _3653_ (.A1(\i2c_temp_word[13] ),
    .A2(net85),
    .B1(net63),
    .B2(net544),
    .X(_0160_));
 sky130_fd_sc_hd__a22o_2 _3654_ (.A1(\i2c_temp_word[14] ),
    .A2(net85),
    .B1(net63),
    .B2(net661),
    .X(_0161_));
 sky130_fd_sc_hd__a22o_2 _3655_ (.A1(\i2c_temp_word[15] ),
    .A2(net85),
    .B1(net63),
    .B2(net501),
    .X(_0162_));
 sky130_fd_sc_hd__nor2_2 _3656_ (.A(\wr_data[1] ),
    .B(_0815_),
    .Y(_1717_));
 sky130_fd_sc_hd__or2_2 _3657_ (.A(\wr_data[1] ),
    .B(_0815_),
    .X(_1718_));
 sky130_fd_sc_hd__a22o_2 _3658_ (.A1(net963),
    .A2(_0815_),
    .B1(_1717_),
    .B2(\wr_data[0] ),
    .X(_0163_));
 sky130_fd_sc_hd__a22o_2 _3659_ (.A1(net800),
    .A2(_0815_),
    .B1(_1717_),
    .B2(\wr_data[3] ),
    .X(_0164_));
 sky130_fd_sc_hd__o22a_2 _3660_ (.A1(\r_ctrl[4] ),
    .A2(_0814_),
    .B1(_1718_),
    .B2(\wr_data[4] ),
    .X(_0165_));
 sky130_fd_sc_hd__o22a_2 _3661_ (.A1(\r_ctrl[5] ),
    .A2(_0814_),
    .B1(_1718_),
    .B2(\wr_data[5] ),
    .X(_0166_));
 sky130_fd_sc_hd__o22a_2 _3662_ (.A1(\r_ctrl[9] ),
    .A2(_0814_),
    .B1(_1718_),
    .B2(net876),
    .X(_0167_));
 sky130_fd_sc_hd__nor2_2 _3663_ (.A(\wr_addr[2] ),
    .B(\wr_addr[3] ),
    .Y(_1719_));
 sky130_fd_sc_hd__and4b_2 _3664_ (.A_N(\wr_addr[5] ),
    .B(\wr_addr[4] ),
    .C(_0812_),
    .D(_1719_),
    .X(_1720_));
 sky130_fd_sc_hd__nand4b_1 _3665_ (.A_N(\wr_addr[5] ),
    .B(\wr_addr[4] ),
    .C(_0812_),
    .D(_1719_),
    .Y(_1721_));
 sky130_fd_sc_hd__nor2_2 _3666_ (.A(net111),
    .B(net163),
    .Y(_1722_));
 sky130_fd_sc_hd__nand2_2 _3667_ (.A(net108),
    .B(_1721_),
    .Y(_1723_));
 sky130_fd_sc_hd__a22o_2 _3668_ (.A1(\wr_data[0] ),
    .A2(net163),
    .B1(net62),
    .B2(net767),
    .X(_0168_));
 sky130_fd_sc_hd__and2_2 _3669_ (.A(\wr_data[1] ),
    .B(_0815_),
    .X(_1724_));
 sky130_fd_sc_hd__mux2_1 _3670_ (.A0(net758),
    .A1(_1724_),
    .S(_1723_),
    .X(_0169_));
 sky130_fd_sc_hd__a22o_2 _3671_ (.A1(\wr_data[2] ),
    .A2(net163),
    .B1(net62),
    .B2(net766),
    .X(_0170_));
 sky130_fd_sc_hd__o22a_2 _3672_ (.A1(\wr_data[3] ),
    .A2(_1721_),
    .B1(_1723_),
    .B2(net879),
    .X(_0171_));
 sky130_fd_sc_hd__a22o_2 _3673_ (.A1(\wr_data[4] ),
    .A2(net163),
    .B1(net62),
    .B2(net788),
    .X(_0172_));
 sky130_fd_sc_hd__a22o_2 _3674_ (.A1(\wr_data[5] ),
    .A2(net163),
    .B1(net62),
    .B2(net811),
    .X(_0173_));
 sky130_fd_sc_hd__o22a_2 _3675_ (.A1(\wr_data[6] ),
    .A2(_1721_),
    .B1(_1723_),
    .B2(net919),
    .X(_0174_));
 sky130_fd_sc_hd__a22o_2 _3676_ (.A1(net533),
    .A2(net162),
    .B1(net61),
    .B2(net890),
    .X(_0175_));
 sky130_fd_sc_hd__o22a_2 _3677_ (.A1(net612),
    .A2(net161),
    .B1(_1723_),
    .B2(net891),
    .X(_0176_));
 sky130_fd_sc_hd__a22o_2 _3678_ (.A1(net550),
    .A2(net162),
    .B1(net61),
    .B2(net722),
    .X(_0177_));
 sky130_fd_sc_hd__a22o_2 _3679_ (.A1(net496),
    .A2(net162),
    .B1(net61),
    .B2(net808),
    .X(_0178_));
 sky130_fd_sc_hd__a22o_2 _3680_ (.A1(net778),
    .A2(net162),
    .B1(net61),
    .B2(net795),
    .X(_0179_));
 sky130_fd_sc_hd__a22o_2 _3681_ (.A1(net770),
    .A2(net162),
    .B1(net61),
    .B2(\r_i2c_cfg[21] ),
    .X(_0180_));
 sky130_fd_sc_hd__a22o_2 _3682_ (.A1(\wr_data[22] ),
    .A2(net162),
    .B1(net61),
    .B2(net805),
    .X(_0181_));
 sky130_fd_sc_hd__a22o_2 _3683_ (.A1(\wr_data[23] ),
    .A2(net162),
    .B1(net61),
    .B2(net762),
    .X(_0182_));
 sky130_fd_sc_hd__a22o_2 _3684_ (.A1(\wr_data[24] ),
    .A2(net162),
    .B1(net61),
    .B2(net715),
    .X(_0183_));
 sky130_fd_sc_hd__a22o_2 _3685_ (.A1(\wr_data[25] ),
    .A2(net162),
    .B1(net61),
    .B2(net694),
    .X(_0184_));
 sky130_fd_sc_hd__o22a_2 _3686_ (.A1(net801),
    .A2(net161),
    .B1(_1723_),
    .B2(\r_i2c_cfg[26] ),
    .X(_0185_));
 sky130_fd_sc_hd__a22o_2 _3687_ (.A1(net699),
    .A2(net163),
    .B1(net62),
    .B2(net416),
    .X(_0186_));
 sky130_fd_sc_hd__a22o_2 _3688_ (.A1(\wr_data[28] ),
    .A2(net163),
    .B1(net62),
    .B2(net750),
    .X(_0187_));
 sky130_fd_sc_hd__o22a_2 _3689_ (.A1(\wr_data[29] ),
    .A2(net161),
    .B1(_1723_),
    .B2(net838),
    .X(_0188_));
 sky130_fd_sc_hd__o22a_2 _3690_ (.A1(\wr_data[30] ),
    .A2(net161),
    .B1(_1723_),
    .B2(net833),
    .X(_0189_));
 sky130_fd_sc_hd__a22o_2 _3691_ (.A1(\wr_data[31] ),
    .A2(net162),
    .B1(net61),
    .B2(net840),
    .X(_0190_));
 sky130_fd_sc_hd__nor3b_2 _3692_ (.A(\wr_addr[7] ),
    .B(\wr_addr[8] ),
    .C_N(\wr_addr[6] ),
    .Y(_1725_));
 sky130_fd_sc_hd__and2_2 _3693_ (.A(\wr_addr[2] ),
    .B(\wr_addr[3] ),
    .X(_1726_));
 sky130_fd_sc_hd__and3_2 _3694_ (.A(_0813_),
    .B(_1725_),
    .C(_1726_),
    .X(_1727_));
 sky130_fd_sc_hd__o21ai_2 _3695_ (.A1(net111),
    .A2(_1727_),
    .B1(wr_en),
    .Y(_1728_));
 sky130_fd_sc_hd__inv_2 _3696_ (.A(net59),
    .Y(_1729_));
 sky130_fd_sc_hd__nor2_2 _3697_ (.A(net111),
    .B(net59),
    .Y(_1730_));
 sky130_fd_sc_hd__or2_2 _3698_ (.A(net112),
    .B(net59),
    .X(_1731_));
 sky130_fd_sc_hd__a22o_2 _3699_ (.A1(\hyst_q[4] ),
    .A2(net60),
    .B1(net35),
    .B2(\wr_data[0] ),
    .X(_0191_));
 sky130_fd_sc_hd__mux2_1 _3700_ (.A0(_1724_),
    .A1(\hyst_q[5] ),
    .S(net60),
    .X(_0192_));
 sky130_fd_sc_hd__a22o_2 _3701_ (.A1(net927),
    .A2(net60),
    .B1(net35),
    .B2(\wr_data[2] ),
    .X(_0193_));
 sky130_fd_sc_hd__o22a_2 _3702_ (.A1(\hyst_q[7] ),
    .A2(_1729_),
    .B1(_1731_),
    .B2(\wr_data[3] ),
    .X(_0194_));
 sky130_fd_sc_hd__a22o_2 _3703_ (.A1(net961),
    .A2(net60),
    .B1(net35),
    .B2(\wr_data[4] ),
    .X(_0195_));
 sky130_fd_sc_hd__a22o_2 _3704_ (.A1(\hyst_q[9] ),
    .A2(net60),
    .B1(_1730_),
    .B2(\wr_data[5] ),
    .X(_0196_));
 sky130_fd_sc_hd__a22o_2 _3705_ (.A1(\hyst_q[10] ),
    .A2(net60),
    .B1(_1730_),
    .B2(net596),
    .X(_0197_));
 sky130_fd_sc_hd__a22o_2 _3706_ (.A1(\hyst_q[11] ),
    .A2(net59),
    .B1(net35),
    .B2(\wr_data[7] ),
    .X(_0198_));
 sky130_fd_sc_hd__o22a_2 _3707_ (.A1(\r_alarm_cfg[8] ),
    .A2(_1729_),
    .B1(_1731_),
    .B2(net515),
    .X(_0199_));
 sky130_fd_sc_hd__o22a_2 _3708_ (.A1(\r_alarm_cfg[9] ),
    .A2(_1729_),
    .B1(_1731_),
    .B2(net876),
    .X(_0200_));
 sky130_fd_sc_hd__a22o_2 _3709_ (.A1(\r_alarm_cfg[10] ),
    .A2(net59),
    .B1(net35),
    .B2(net818),
    .X(_0201_));
 sky130_fd_sc_hd__a22o_2 _3710_ (.A1(\r_alarm_cfg[11] ),
    .A2(net59),
    .B1(net35),
    .B2(net843),
    .X(_0202_));
 sky130_fd_sc_hd__a22o_2 _3711_ (.A1(\r_alarm_cfg[12] ),
    .A2(net59),
    .B1(net35),
    .B2(net829),
    .X(_0203_));
 sky130_fd_sc_hd__a22o_2 _3712_ (.A1(\r_alarm_cfg[13] ),
    .A2(net59),
    .B1(net35),
    .B2(net816),
    .X(_0204_));
 sky130_fd_sc_hd__a22o_2 _3713_ (.A1(\r_alarm_cfg[14] ),
    .A2(net59),
    .B1(net35),
    .B2(net867),
    .X(_0205_));
 sky130_fd_sc_hd__a22o_2 _3714_ (.A1(\r_alarm_cfg[15] ),
    .A2(net59),
    .B1(net35),
    .B2(net899),
    .X(_0206_));
 sky130_fd_sc_hd__mux2_1 _3715_ (.A0(\wr_addr[2] ),
    .A1(net545),
    .S(net172),
    .X(_0207_));
 sky130_fd_sc_hd__mux2_1 _3716_ (.A0(\wr_addr[3] ),
    .A1(net559),
    .S(net172),
    .X(_0208_));
 sky130_fd_sc_hd__mux2_1 _3717_ (.A0(net633),
    .A1(net555),
    .S(net172),
    .X(_0209_));
 sky130_fd_sc_hd__mux2_1 _3718_ (.A0(\wr_addr[5] ),
    .A1(net387),
    .S(net172),
    .X(_0210_));
 sky130_fd_sc_hd__mux2_1 _3719_ (.A0(\wr_addr[6] ),
    .A1(net576),
    .S(net172),
    .X(_0211_));
 sky130_fd_sc_hd__mux2_1 _3720_ (.A0(\wr_addr[7] ),
    .A1(net534),
    .S(net172),
    .X(_0212_));
 sky130_fd_sc_hd__mux2_1 _3721_ (.A0(\wr_addr[8] ),
    .A1(net508),
    .S(net172),
    .X(_0213_));
 sky130_fd_sc_hd__mux2_1 _3722_ (.A0(net711),
    .A1(net611),
    .S(net102),
    .X(_0214_));
 sky130_fd_sc_hd__mux2_1 _3723_ (.A0(\rd_addr[3] ),
    .A1(net538),
    .S(net102),
    .X(_0215_));
 sky130_fd_sc_hd__mux2_1 _3724_ (.A0(net905),
    .A1(net490),
    .S(net102),
    .X(_0216_));
 sky130_fd_sc_hd__mux2_1 _3725_ (.A0(net862),
    .A1(net563),
    .S(net102),
    .X(_0217_));
 sky130_fd_sc_hd__mux2_1 _3726_ (.A0(net909),
    .A1(net514),
    .S(net102),
    .X(_0218_));
 sky130_fd_sc_hd__mux2_1 _3727_ (.A0(net914),
    .A1(net428),
    .S(net102),
    .X(_0219_));
 sky130_fd_sc_hd__mux2_1 _3728_ (.A0(net826),
    .A1(net592),
    .S(net101),
    .X(_0220_));
 sky130_fd_sc_hd__mux2_1 _3729_ (.A0(net611),
    .A1(net545),
    .S(_0843_),
    .X(_0221_));
 sky130_fd_sc_hd__mux2_1 _3730_ (.A0(net597),
    .A1(net559),
    .S(_0843_),
    .X(_0222_));
 sky130_fd_sc_hd__mux2_1 _3731_ (.A0(\rx_data[2] ),
    .A1(net555),
    .S(_0843_),
    .X(_0223_));
 sky130_fd_sc_hd__mux2_1 _3732_ (.A0(net563),
    .A1(net387),
    .S(_0843_),
    .X(_0224_));
 sky130_fd_sc_hd__mux2_1 _3733_ (.A0(net562),
    .A1(net576),
    .S(_0843_),
    .X(_0225_));
 sky130_fd_sc_hd__mux2_1 _3734_ (.A0(net502),
    .A1(net534),
    .S(_0843_),
    .X(_0226_));
 sky130_fd_sc_hd__mux2_1 _3735_ (.A0(net592),
    .A1(net508),
    .S(_0843_),
    .X(_0227_));
 sky130_fd_sc_hd__mux2_1 _3736_ (.A0(\ema_x[4] ),
    .A1(net718),
    .S(net86),
    .X(_0228_));
 sky130_fd_sc_hd__mux2_1 _3737_ (.A0(\ema_x[5] ),
    .A1(net623),
    .S(net86),
    .X(_0229_));
 sky130_fd_sc_hd__mux2_1 _3738_ (.A0(\ema_x[6] ),
    .A1(net675),
    .S(net86),
    .X(_0230_));
 sky130_fd_sc_hd__mux2_1 _3739_ (.A0(\ema_x[7] ),
    .A1(net602),
    .S(net86),
    .X(_0231_));
 sky130_fd_sc_hd__mux2_1 _3740_ (.A0(\ema_x[8] ),
    .A1(net465),
    .S(net87),
    .X(_0232_));
 sky130_fd_sc_hd__mux2_1 _3741_ (.A0(net780),
    .A1(\i2c_temp_word[9] ),
    .S(net85),
    .X(_0233_));
 sky130_fd_sc_hd__mux2_1 _3742_ (.A0(\ema_x[10] ),
    .A1(net728),
    .S(net87),
    .X(_0234_));
 sky130_fd_sc_hd__mux2_1 _3743_ (.A0(net836),
    .A1(\i2c_temp_word[11] ),
    .S(net85),
    .X(_0235_));
 sky130_fd_sc_hd__mux2_1 _3744_ (.A0(net787),
    .A1(\i2c_temp_word[12] ),
    .S(net85),
    .X(_0236_));
 sky130_fd_sc_hd__mux2_1 _3745_ (.A0(net781),
    .A1(\i2c_temp_word[13] ),
    .S(net85),
    .X(_0237_));
 sky130_fd_sc_hd__mux2_1 _3746_ (.A0(net936),
    .A1(\i2c_temp_word[14] ),
    .S(_0818_),
    .X(_0238_));
 sky130_fd_sc_hd__mux2_1 _3747_ (.A0(\u_ema.x[15] ),
    .A1(\i2c_temp_word[15] ),
    .S(_0818_),
    .X(_0239_));
 sky130_fd_sc_hd__and2_2 _3748_ (.A(\hyst_q[11] ),
    .B(\r_alarm_low_warn[11] ),
    .X(_1732_));
 sky130_fd_sc_hd__or2_2 _3749_ (.A(\hyst_q[11] ),
    .B(\r_alarm_low_warn[11] ),
    .X(_1733_));
 sky130_fd_sc_hd__nand2_2 _3750_ (.A(\hyst_q[10] ),
    .B(\r_alarm_low_warn[10] ),
    .Y(_1734_));
 sky130_fd_sc_hd__or2_2 _3751_ (.A(\hyst_q[10] ),
    .B(\r_alarm_low_warn[10] ),
    .X(_1735_));
 sky130_fd_sc_hd__nand2_2 _3752_ (.A(_1734_),
    .B(_1735_),
    .Y(_1736_));
 sky130_fd_sc_hd__nand2_2 _3753_ (.A(\hyst_q[9] ),
    .B(\r_alarm_low_warn[9] ),
    .Y(_1737_));
 sky130_fd_sc_hd__or2_2 _3754_ (.A(\hyst_q[9] ),
    .B(\r_alarm_low_warn[9] ),
    .X(_1738_));
 sky130_fd_sc_hd__nand2_2 _3755_ (.A(\hyst_q[8] ),
    .B(\r_alarm_low_warn[8] ),
    .Y(_1739_));
 sky130_fd_sc_hd__or2_2 _3756_ (.A(\hyst_q[8] ),
    .B(\r_alarm_low_warn[8] ),
    .X(_1740_));
 sky130_fd_sc_hd__nand2_2 _3757_ (.A(_1739_),
    .B(_1740_),
    .Y(_1741_));
 sky130_fd_sc_hd__and2_2 _3758_ (.A(\hyst_q[7] ),
    .B(\r_alarm_low_warn[7] ),
    .X(_1742_));
 sky130_fd_sc_hd__or2_2 _3759_ (.A(\hyst_q[7] ),
    .B(\r_alarm_low_warn[7] ),
    .X(_1743_));
 sky130_fd_sc_hd__nand2_2 _3760_ (.A(\hyst_q[6] ),
    .B(\r_alarm_low_warn[6] ),
    .Y(_1744_));
 sky130_fd_sc_hd__nand2_2 _3761_ (.A(\hyst_q[5] ),
    .B(\r_alarm_low_warn[5] ),
    .Y(_1745_));
 sky130_fd_sc_hd__xnor2_2 _3762_ (.A(\hyst_q[5] ),
    .B(\r_alarm_low_warn[5] ),
    .Y(_1746_));
 sky130_fd_sc_hd__nand2_2 _3763_ (.A(\hyst_q[4] ),
    .B(\r_alarm_low_warn[4] ),
    .Y(_1747_));
 sky130_fd_sc_hd__o21ai_2 _3764_ (.A1(_1746_),
    .A2(_1747_),
    .B1(_1745_),
    .Y(_1748_));
 sky130_fd_sc_hd__or2_2 _3765_ (.A(\hyst_q[6] ),
    .B(\r_alarm_low_warn[6] ),
    .X(_1749_));
 sky130_fd_sc_hd__nand2_2 _3766_ (.A(_1744_),
    .B(_1749_),
    .Y(_1750_));
 sky130_fd_sc_hd__a21bo_2 _3767_ (.A1(_1748_),
    .A2(_1749_),
    .B1_N(_1744_),
    .X(_1751_));
 sky130_fd_sc_hd__o21a_2 _3768_ (.A1(_1742_),
    .A2(_1751_),
    .B1(_1743_),
    .X(_1752_));
 sky130_fd_sc_hd__a21boi_2 _3769_ (.A1(_1740_),
    .A2(_1752_),
    .B1_N(_1739_),
    .Y(_1753_));
 sky130_fd_sc_hd__a21boi_2 _3770_ (.A1(_1737_),
    .A2(_1753_),
    .B1_N(_1738_),
    .Y(_1754_));
 sky130_fd_sc_hd__a21bo_2 _3771_ (.A1(_1735_),
    .A2(_1754_),
    .B1_N(_1734_),
    .X(_1755_));
 sky130_fd_sc_hd__o21ai_2 _3772_ (.A1(_1732_),
    .A2(_1755_),
    .B1(_1733_),
    .Y(_1756_));
 sky130_fd_sc_hd__o211a_2 _3773_ (.A1(_1732_),
    .A2(_1755_),
    .B1(_1733_),
    .C1(\r_alarm_low_warn[12] ),
    .X(_1757_));
 sky130_fd_sc_hd__and2_2 _3774_ (.A(\r_alarm_low_warn[13] ),
    .B(_1757_),
    .X(_1758_));
 sky130_fd_sc_hd__nand2_2 _3775_ (.A(\r_alarm_low_warn[14] ),
    .B(_1758_),
    .Y(_1759_));
 sky130_fd_sc_hd__xnor2_2 _3776_ (.A(_0749_),
    .B(_1759_),
    .Y(_1760_));
 sky130_fd_sc_hd__xnor2_2 _3777_ (.A(\r_alarm_low_warn[12] ),
    .B(_1756_),
    .Y(_1761_));
 sky130_fd_sc_hd__nor2_2 _3778_ (.A(net195),
    .B(_1761_),
    .Y(_1762_));
 sky130_fd_sc_hd__nor2_2 _3779_ (.A(\r_alarm_low_warn[13] ),
    .B(_1757_),
    .Y(_1763_));
 sky130_fd_sc_hd__or2_2 _3780_ (.A(_1758_),
    .B(_1763_),
    .X(_1764_));
 sky130_fd_sc_hd__nand2_2 _3781_ (.A(_1737_),
    .B(_1738_),
    .Y(_1765_));
 sky130_fd_sc_hd__xnor2_2 _3782_ (.A(_1753_),
    .B(_1765_),
    .Y(_1766_));
 sky130_fd_sc_hd__xnor2_2 _3783_ (.A(_1741_),
    .B(_1752_),
    .Y(_1767_));
 sky130_fd_sc_hd__nand2_2 _3784_ (.A(net191),
    .B(_1767_),
    .Y(_1768_));
 sky130_fd_sc_hd__and2b_2 _3785_ (.A_N(_1742_),
    .B(_1743_),
    .X(_1769_));
 sky130_fd_sc_hd__xnor2_2 _3786_ (.A(_1751_),
    .B(_1769_),
    .Y(_1770_));
 sky130_fd_sc_hd__xnor2_2 _3787_ (.A(_1746_),
    .B(_1747_),
    .Y(_1771_));
 sky130_fd_sc_hd__or2_2 _3788_ (.A(\hyst_q[4] ),
    .B(\r_alarm_low_warn[4] ),
    .X(_1772_));
 sky130_fd_sc_hd__nand2_2 _3789_ (.A(_1747_),
    .B(_1772_),
    .Y(_1773_));
 sky130_fd_sc_hd__o21a_2 _3790_ (.A1(\ema_y[4] ),
    .A2(_1773_),
    .B1(_1571_),
    .X(_1774_));
 sky130_fd_sc_hd__a221o_2 _3791_ (.A1(\ema_y[5] ),
    .A2(_1771_),
    .B1(_1773_),
    .B2(\ema_y[4] ),
    .C1(_1774_),
    .X(_1775_));
 sky130_fd_sc_hd__xor2_2 _3792_ (.A(_1748_),
    .B(_1750_),
    .X(_1776_));
 sky130_fd_sc_hd__o221a_2 _3793_ (.A1(\ema_y[5] ),
    .A2(_1771_),
    .B1(_1776_),
    .B2(net207),
    .C1(_1775_),
    .X(_1777_));
 sky130_fd_sc_hd__a22o_2 _3794_ (.A1(\ema_y[7] ),
    .A2(_1770_),
    .B1(_1776_),
    .B2(net207),
    .X(_1778_));
 sky130_fd_sc_hd__o221a_2 _3795_ (.A1(\ema_y[7] ),
    .A2(_1770_),
    .B1(_1777_),
    .B2(_1778_),
    .C1(_1768_),
    .X(_1779_));
 sky130_fd_sc_hd__a2bb2o_2 _3796_ (.A1_N(_1767_),
    .A2_N(net191),
    .B1(\ema_y[9] ),
    .B2(_1766_),
    .X(_1780_));
 sky130_fd_sc_hd__xnor2_2 _3797_ (.A(_1736_),
    .B(_1754_),
    .Y(_1781_));
 sky130_fd_sc_hd__inv_2 _3798_ (.A(_1781_),
    .Y(_1782_));
 sky130_fd_sc_hd__a2bb2o_2 _3799_ (.A1_N(\ema_y[9] ),
    .A2_N(_1766_),
    .B1(_1781_),
    .B2(net193),
    .X(_1783_));
 sky130_fd_sc_hd__o21ba_2 _3800_ (.A1(_1779_),
    .A2(_1780_),
    .B1_N(_1783_),
    .X(_1784_));
 sky130_fd_sc_hd__and2b_2 _3801_ (.A_N(_1732_),
    .B(_1733_),
    .X(_1785_));
 sky130_fd_sc_hd__xnor2_2 _3802_ (.A(_1755_),
    .B(_1785_),
    .Y(_1786_));
 sky130_fd_sc_hd__a221o_2 _3803_ (.A1(\ema_y[10] ),
    .A2(_1782_),
    .B1(_1786_),
    .B2(\ema_y[11] ),
    .C1(_1784_),
    .X(_1787_));
 sky130_fd_sc_hd__o2bb2a_2 _3804_ (.A1_N(net195),
    .A2_N(_1761_),
    .B1(_1786_),
    .B2(\ema_y[11] ),
    .X(_1788_));
 sky130_fd_sc_hd__a221o_2 _3805_ (.A1(\ema_y[13] ),
    .A2(_1764_),
    .B1(_1787_),
    .B2(_1788_),
    .C1(_1762_),
    .X(_1789_));
 sky130_fd_sc_hd__or2_2 _3806_ (.A(\r_alarm_low_warn[14] ),
    .B(_1758_),
    .X(_1790_));
 sky130_fd_sc_hd__nand2_2 _3807_ (.A(_1759_),
    .B(_1790_),
    .Y(_1791_));
 sky130_fd_sc_hd__o221a_2 _3808_ (.A1(\ema_y[13] ),
    .A2(_1764_),
    .B1(_1791_),
    .B2(\ema_y[14] ),
    .C1(_1789_),
    .X(_1792_));
 sky130_fd_sc_hd__and2_2 _3809_ (.A(\ema_y[14] ),
    .B(_1791_),
    .X(_1793_));
 sky130_fd_sc_hd__a2bb2o_2 _3810_ (.A1_N(_1792_),
    .A2_N(_1793_),
    .B1(net206),
    .B2(_1760_),
    .X(_1794_));
 sky130_fd_sc_hd__o211a_2 _3811_ (.A1(net206),
    .A2(_1760_),
    .B1(_1794_),
    .C1(net5),
    .X(_1795_));
 sky130_fd_sc_hd__o21ai_2 _3812_ (.A1(_1544_),
    .A2(_1610_),
    .B1(alarm_valid),
    .Y(_1796_));
 sky130_fd_sc_hd__a21o_2 _3813_ (.A1(net5),
    .A2(_1796_),
    .B1(_1611_),
    .X(_1797_));
 sky130_fd_sc_hd__a21o_2 _3814_ (.A1(_1543_),
    .A2(_1795_),
    .B1(_1797_),
    .X(_0240_));
 sky130_fd_sc_hd__a2111oi_4 _3815_ (.A1(_0752_),
    .A2(_1580_),
    .B1(_1610_),
    .C1(_1795_),
    .D1(_1544_),
    .Y(_1798_));
 sky130_fd_sc_hd__mux2_1 _3816_ (.A0(net12),
    .A1(net186),
    .S(\u_alarm.cnt_lo[0] ),
    .X(_0241_));
 sky130_fd_sc_hd__a32o_2 _3817_ (.A1(_1581_),
    .A2(_1589_),
    .A3(net13),
    .B1(net186),
    .B2(net848),
    .X(_0242_));
 sky130_fd_sc_hd__a22o_2 _3818_ (.A1(net895),
    .A2(net186),
    .B1(_1588_),
    .B2(net12),
    .X(_0243_));
 sky130_fd_sc_hd__a22o_2 _3819_ (.A1(net698),
    .A2(net186),
    .B1(_1595_),
    .B2(net12),
    .X(_0244_));
 sky130_fd_sc_hd__a22o_2 _3820_ (.A1(net956),
    .A2(net186),
    .B1(_1598_),
    .B2(net12),
    .X(_0245_));
 sky130_fd_sc_hd__a22o_2 _3821_ (.A1(net735),
    .A2(net186),
    .B1(_1604_),
    .B2(net12),
    .X(_0246_));
 sky130_fd_sc_hd__a32o_2 _3822_ (.A1(_1584_),
    .A2(_1606_),
    .A3(net13),
    .B1(net186),
    .B2(net692),
    .X(_0247_));
 sky130_fd_sc_hd__a22o_2 _3823_ (.A1(net807),
    .A2(net186),
    .B1(_1586_),
    .B2(net13),
    .X(_0248_));
 sky130_fd_sc_hd__nor2_2 _3824_ (.A(_0734_),
    .B(\hyst_q[11] ),
    .Y(_1799_));
 sky130_fd_sc_hd__inv_2 _3825_ (.A(_1799_),
    .Y(_1800_));
 sky130_fd_sc_hd__and2_2 _3826_ (.A(_0734_),
    .B(\hyst_q[11] ),
    .X(_1801_));
 sky130_fd_sc_hd__and2b_2 _3827_ (.A_N(\hyst_q[10] ),
    .B(\r_alarm_high_warn[10] ),
    .X(_1802_));
 sky130_fd_sc_hd__and2b_2 _3828_ (.A_N(\r_alarm_high_warn[10] ),
    .B(\hyst_q[10] ),
    .X(_1803_));
 sky130_fd_sc_hd__nor2_2 _3829_ (.A(_1802_),
    .B(_1803_),
    .Y(_1804_));
 sky130_fd_sc_hd__and2b_2 _3830_ (.A_N(\r_alarm_high_warn[9] ),
    .B(\hyst_q[9] ),
    .X(_1805_));
 sky130_fd_sc_hd__nand2b_2 _3831_ (.A_N(\r_alarm_high_warn[9] ),
    .B(\hyst_q[9] ),
    .Y(_1806_));
 sky130_fd_sc_hd__and2b_2 _3832_ (.A_N(\hyst_q[9] ),
    .B(\r_alarm_high_warn[9] ),
    .X(_1807_));
 sky130_fd_sc_hd__nand2b_2 _3833_ (.A_N(\hyst_q[8] ),
    .B(\r_alarm_high_warn[8] ),
    .Y(_1808_));
 sky130_fd_sc_hd__nand2b_2 _3834_ (.A_N(\r_alarm_high_warn[8] ),
    .B(\hyst_q[8] ),
    .Y(_1809_));
 sky130_fd_sc_hd__nand2_2 _3835_ (.A(_1808_),
    .B(_1809_),
    .Y(_1810_));
 sky130_fd_sc_hd__nand2b_2 _3836_ (.A_N(\hyst_q[7] ),
    .B(\r_alarm_high_warn[7] ),
    .Y(_1811_));
 sky130_fd_sc_hd__nand2b_2 _3837_ (.A_N(\r_alarm_high_warn[7] ),
    .B(\hyst_q[7] ),
    .Y(_1812_));
 sky130_fd_sc_hd__and2b_2 _3838_ (.A_N(\hyst_q[6] ),
    .B(\r_alarm_high_warn[6] ),
    .X(_1813_));
 sky130_fd_sc_hd__and2b_2 _3839_ (.A_N(\hyst_q[5] ),
    .B(\r_alarm_high_warn[5] ),
    .X(_1814_));
 sky130_fd_sc_hd__nand2b_2 _3840_ (.A_N(\r_alarm_high_warn[4] ),
    .B(\hyst_q[4] ),
    .Y(_1815_));
 sky130_fd_sc_hd__xnor2_2 _3841_ (.A(\r_alarm_high_warn[5] ),
    .B(\hyst_q[5] ),
    .Y(_1816_));
 sky130_fd_sc_hd__a21o_2 _3842_ (.A1(_1815_),
    .A2(_1816_),
    .B1(_1814_),
    .X(_1817_));
 sky130_fd_sc_hd__and2b_2 _3843_ (.A_N(\r_alarm_high_warn[6] ),
    .B(\hyst_q[6] ),
    .X(_1818_));
 sky130_fd_sc_hd__nor2_2 _3844_ (.A(_1813_),
    .B(_1818_),
    .Y(_1819_));
 sky130_fd_sc_hd__a21oi_2 _3845_ (.A1(_1817_),
    .A2(_1819_),
    .B1(_1813_),
    .Y(_1820_));
 sky130_fd_sc_hd__a21bo_2 _3846_ (.A1(_1811_),
    .A2(_1820_),
    .B1_N(_1812_),
    .X(_1821_));
 sky130_fd_sc_hd__o21ai_2 _3847_ (.A1(_1810_),
    .A2(_1821_),
    .B1(_1808_),
    .Y(_1822_));
 sky130_fd_sc_hd__a21o_2 _3848_ (.A1(_1806_),
    .A2(_1822_),
    .B1(_1807_),
    .X(_1823_));
 sky130_fd_sc_hd__a21oi_2 _3849_ (.A1(_1804_),
    .A2(_1823_),
    .B1(_1802_),
    .Y(_1824_));
 sky130_fd_sc_hd__a21oi_2 _3850_ (.A1(_1800_),
    .A2(_1824_),
    .B1(_1801_),
    .Y(_1825_));
 sky130_fd_sc_hd__or3_2 _3851_ (.A(\r_alarm_high_warn[13] ),
    .B(\r_alarm_high_warn[12] ),
    .C(_1825_),
    .X(_1826_));
 sky130_fd_sc_hd__nor2_2 _3852_ (.A(\r_alarm_high_warn[14] ),
    .B(_1826_),
    .Y(_1827_));
 sky130_fd_sc_hd__xnor2_2 _3853_ (.A(\r_alarm_high_warn[15] ),
    .B(_1827_),
    .Y(_1828_));
 sky130_fd_sc_hd__nor2_2 _3854_ (.A(net206),
    .B(_1828_),
    .Y(_1829_));
 sky130_fd_sc_hd__and2_2 _3855_ (.A(\r_alarm_high_warn[14] ),
    .B(_1826_),
    .X(_1830_));
 sky130_fd_sc_hd__nor2_2 _3856_ (.A(_1827_),
    .B(_1830_),
    .Y(_1831_));
 sky130_fd_sc_hd__o21ai_2 _3857_ (.A1(\r_alarm_high_warn[12] ),
    .A2(_1825_),
    .B1(\r_alarm_high_warn[13] ),
    .Y(_1832_));
 sky130_fd_sc_hd__and2_2 _3858_ (.A(_1826_),
    .B(_1832_),
    .X(_1833_));
 sky130_fd_sc_hd__xnor2_2 _3859_ (.A(_0732_),
    .B(_1825_),
    .Y(_1834_));
 sky130_fd_sc_hd__or2_2 _3860_ (.A(_1799_),
    .B(_1801_),
    .X(_1835_));
 sky130_fd_sc_hd__xnor2_2 _3861_ (.A(_1824_),
    .B(_1835_),
    .Y(_1836_));
 sky130_fd_sc_hd__xnor2_2 _3862_ (.A(_1804_),
    .B(_1823_),
    .Y(_1837_));
 sky130_fd_sc_hd__and2_2 _3863_ (.A(\ema_y[10] ),
    .B(_1837_),
    .X(_1838_));
 sky130_fd_sc_hd__xnor2_2 _3864_ (.A(_1810_),
    .B(_1821_),
    .Y(_1839_));
 sky130_fd_sc_hd__nor2_2 _3865_ (.A(_1805_),
    .B(_1807_),
    .Y(_1840_));
 sky130_fd_sc_hd__xnor2_2 _3866_ (.A(_1822_),
    .B(_1840_),
    .Y(_1841_));
 sky130_fd_sc_hd__nand2_2 _3867_ (.A(_1811_),
    .B(_1812_),
    .Y(_1842_));
 sky130_fd_sc_hd__xnor2_2 _3868_ (.A(_1820_),
    .B(_1842_),
    .Y(_1843_));
 sky130_fd_sc_hd__xnor2_2 _3869_ (.A(_1817_),
    .B(_1819_),
    .Y(_1844_));
 sky130_fd_sc_hd__xnor2_2 _3870_ (.A(_1815_),
    .B(_1816_),
    .Y(_1845_));
 sky130_fd_sc_hd__xnor2_2 _3871_ (.A(\r_alarm_high_warn[4] ),
    .B(\hyst_q[4] ),
    .Y(_1846_));
 sky130_fd_sc_hd__a22oi_2 _3872_ (.A1(\ema_y[5] ),
    .A2(_1845_),
    .B1(_1846_),
    .B2(\ema_y[4] ),
    .Y(_1847_));
 sky130_fd_sc_hd__nor2_2 _3873_ (.A(\ema_y[4] ),
    .B(_1846_),
    .Y(_1848_));
 sky130_fd_sc_hd__o22a_2 _3874_ (.A1(\r_alarm_high_warn[1] ),
    .A2(_0746_),
    .B1(\r_alarm_high_warn[0] ),
    .B2(_0747_),
    .X(_1849_));
 sky130_fd_sc_hd__nor3b_2 _3875_ (.A(_1494_),
    .B(_1495_),
    .C_N(_1849_),
    .Y(_1850_));
 sky130_fd_sc_hd__o31ai_2 _3876_ (.A1(_1498_),
    .A2(_1848_),
    .A3(_1850_),
    .B1(_1847_),
    .Y(_1851_));
 sky130_fd_sc_hd__o221a_2 _3877_ (.A1(net207),
    .A2(_1844_),
    .B1(_1845_),
    .B2(\ema_y[5] ),
    .C1(_1851_),
    .X(_1852_));
 sky130_fd_sc_hd__a221o_2 _3878_ (.A1(\ema_y[7] ),
    .A2(_1843_),
    .B1(_1844_),
    .B2(net207),
    .C1(_1852_),
    .X(_1853_));
 sky130_fd_sc_hd__o221a_2 _3879_ (.A1(\ema_y[8] ),
    .A2(_1839_),
    .B1(_1843_),
    .B2(\ema_y[7] ),
    .C1(_1853_),
    .X(_1854_));
 sky130_fd_sc_hd__a221o_2 _3880_ (.A1(\ema_y[8] ),
    .A2(_1839_),
    .B1(_1841_),
    .B2(\ema_y[9] ),
    .C1(_1854_),
    .X(_1855_));
 sky130_fd_sc_hd__o221a_2 _3881_ (.A1(\ema_y[10] ),
    .A2(_1837_),
    .B1(_1841_),
    .B2(\ema_y[9] ),
    .C1(_1855_),
    .X(_1856_));
 sky130_fd_sc_hd__o22a_2 _3882_ (.A1(\ema_y[11] ),
    .A2(_1836_),
    .B1(_1838_),
    .B2(_1856_),
    .X(_1857_));
 sky130_fd_sc_hd__a221o_2 _3883_ (.A1(\ema_y[12] ),
    .A2(_1834_),
    .B1(_1836_),
    .B2(\ema_y[11] ),
    .C1(_1857_),
    .X(_1858_));
 sky130_fd_sc_hd__o221a_2 _3884_ (.A1(\ema_y[13] ),
    .A2(_1833_),
    .B1(_1834_),
    .B2(\ema_y[12] ),
    .C1(_1858_),
    .X(_1859_));
 sky130_fd_sc_hd__o2bb2a_2 _3885_ (.A1_N(net206),
    .A2_N(_1828_),
    .B1(_1831_),
    .B2(\ema_y[14] ),
    .X(_1860_));
 sky130_fd_sc_hd__o21a_2 _3886_ (.A1(_1829_),
    .A2(_1860_),
    .B1(net4),
    .X(_1861_));
 sky130_fd_sc_hd__a221o_2 _3887_ (.A1(\ema_y[14] ),
    .A2(_1831_),
    .B1(_1833_),
    .B2(\ema_y[13] ),
    .C1(_1829_),
    .X(_1862_));
 sky130_fd_sc_hd__o21a_2 _3888_ (.A1(_1859_),
    .A2(_1862_),
    .B1(_1861_),
    .X(_1863_));
 sky130_fd_sc_hd__a21o_2 _3889_ (.A1(net4),
    .A2(_1542_),
    .B1(_1863_),
    .X(_1864_));
 sky130_fd_sc_hd__a221o_2 _3890_ (.A1(net4),
    .A2(net187),
    .B1(_1543_),
    .B2(_1864_),
    .C1(_1545_),
    .X(_0249_));
 sky130_fd_sc_hd__nor2_2 _3891_ (.A(_1541_),
    .B(_1863_),
    .Y(_1865_));
 sky130_fd_sc_hd__or2_2 _3892_ (.A(net4),
    .B(_1514_),
    .X(_1866_));
 sky130_fd_sc_hd__nor2_2 _3893_ (.A(\u_alarm.cnt_hi[0] ),
    .B(_1544_),
    .Y(_1867_));
 sky130_fd_sc_hd__a32o_2 _3894_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1867_),
    .B1(net186),
    .B2(\u_alarm.cnt_hi[0] ),
    .X(_0250_));
 sky130_fd_sc_hd__nor2_2 _3895_ (.A(_1522_),
    .B(_1544_),
    .Y(_1868_));
 sky130_fd_sc_hd__a32o_2 _3896_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1868_),
    .B1(net186),
    .B2(net869),
    .X(_0251_));
 sky130_fd_sc_hd__nor2_2 _3897_ (.A(_1521_),
    .B(_1544_),
    .Y(_1869_));
 sky130_fd_sc_hd__a32o_2 _3898_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1869_),
    .B1(net187),
    .B2(net702),
    .X(_0252_));
 sky130_fd_sc_hd__nor2_2 _3899_ (.A(_1529_),
    .B(_1544_),
    .Y(_1870_));
 sky130_fd_sc_hd__a32o_2 _3900_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1870_),
    .B1(net187),
    .B2(net686),
    .X(_0253_));
 sky130_fd_sc_hd__nor2_2 _3901_ (.A(_1532_),
    .B(_1544_),
    .Y(_1871_));
 sky130_fd_sc_hd__a32o_2 _3902_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1871_),
    .B1(net187),
    .B2(net868),
    .X(_0254_));
 sky130_fd_sc_hd__nor2_2 _3903_ (.A(_1535_),
    .B(_1544_),
    .Y(_1872_));
 sky130_fd_sc_hd__a32o_2 _3904_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1872_),
    .B1(net187),
    .B2(net700),
    .X(_0255_));
 sky130_fd_sc_hd__nor2_2 _3905_ (.A(_1538_),
    .B(_1544_),
    .Y(_1873_));
 sky130_fd_sc_hd__a32o_2 _3906_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1873_),
    .B1(net187),
    .B2(net707),
    .X(_0256_));
 sky130_fd_sc_hd__nor2_2 _3907_ (.A(_1519_),
    .B(_1544_),
    .Y(_1874_));
 sky130_fd_sc_hd__a32o_2 _3908_ (.A1(_1865_),
    .A2(_1866_),
    .A3(_1874_),
    .B1(net187),
    .B2(net753),
    .X(_0257_));
 sky130_fd_sc_hd__or2_2 _3909_ (.A(net201),
    .B(net456),
    .X(_0258_));
 sky130_fd_sc_hd__and3_2 _3910_ (.A(ema_primed),
    .B(\r_ctrl[4] ),
    .C(\r_ctrl[9] ),
    .X(_1875_));
 sky130_fd_sc_hd__nand3_1 _3911_ (.A(ema_primed),
    .B(\r_ctrl[4] ),
    .C(\r_ctrl[9] ),
    .Y(_1876_));
 sky130_fd_sc_hd__a21o_2 _3912_ (.A1(_0747_),
    .A2(net178),
    .B1(net198),
    .X(_1877_));
 sky130_fd_sc_hd__nor2_2 _3913_ (.A(net198),
    .B(_1876_),
    .Y(_1878_));
 sky130_fd_sc_hd__and2b_2 _3914_ (.A_N(\u_ema.acc[0] ),
    .B(\ema_y[0] ),
    .X(_1879_));
 sky130_fd_sc_hd__a22o_2 _3915_ (.A1(net528),
    .A2(_1877_),
    .B1(_1878_),
    .B2(_1879_),
    .X(_0259_));
 sky130_fd_sc_hd__and2b_2 _3916_ (.A_N(\ema_y[1] ),
    .B(\u_ema.acc[1] ),
    .X(_1880_));
 sky130_fd_sc_hd__and2b_2 _3917_ (.A_N(\u_ema.acc[1] ),
    .B(\ema_y[1] ),
    .X(_1881_));
 sky130_fd_sc_hd__or3_2 _3918_ (.A(_1879_),
    .B(_1880_),
    .C(_1881_),
    .X(_1882_));
 sky130_fd_sc_hd__o21ai_2 _3919_ (.A1(_1880_),
    .A2(_1881_),
    .B1(_1879_),
    .Y(_1883_));
 sky130_fd_sc_hd__a32o_2 _3920_ (.A1(_1878_),
    .A2(_1882_),
    .A3(_1883_),
    .B1(net447),
    .B2(net198),
    .X(_0260_));
 sky130_fd_sc_hd__and2b_2 _3921_ (.A_N(\ema_y[2] ),
    .B(\u_ema.acc[2] ),
    .X(_1884_));
 sky130_fd_sc_hd__xnor2_2 _3922_ (.A(\ema_y[2] ),
    .B(\u_ema.acc[2] ),
    .Y(_1885_));
 sky130_fd_sc_hd__nand2_2 _3923_ (.A(_1880_),
    .B(_1885_),
    .Y(_1886_));
 sky130_fd_sc_hd__or2_2 _3924_ (.A(_1880_),
    .B(_1885_),
    .X(_1887_));
 sky130_fd_sc_hd__a21bo_2 _3925_ (.A1(_1886_),
    .A2(_1887_),
    .B1_N(_1882_),
    .X(_1888_));
 sky130_fd_sc_hd__or4b_2 _3926_ (.A(_1879_),
    .B(_1880_),
    .C(_1881_),
    .D_N(_1885_),
    .X(_1889_));
 sky130_fd_sc_hd__a32o_2 _3927_ (.A1(_1878_),
    .A2(_1888_),
    .A3(_1889_),
    .B1(net742),
    .B2(net198),
    .X(_0261_));
 sky130_fd_sc_hd__nand2_2 _3928_ (.A(_0744_),
    .B(\ema_y[0] ),
    .Y(_1890_));
 sky130_fd_sc_hd__xnor2_2 _3929_ (.A(\ema_y[3] ),
    .B(\ema_y[0] ),
    .Y(_1891_));
 sky130_fd_sc_hd__nand2_2 _3930_ (.A(_1884_),
    .B(_1891_),
    .Y(_1892_));
 sky130_fd_sc_hd__xnor2_2 _3931_ (.A(_1884_),
    .B(_1891_),
    .Y(_1893_));
 sky130_fd_sc_hd__nand3_2 _3932_ (.A(_1886_),
    .B(_1889_),
    .C(_1893_),
    .Y(_1894_));
 sky130_fd_sc_hd__a21o_2 _3933_ (.A1(_1886_),
    .A2(_1889_),
    .B1(_1893_),
    .X(_1895_));
 sky130_fd_sc_hd__a32o_2 _3934_ (.A1(_1878_),
    .A2(_1894_),
    .A3(_1895_),
    .B1(\ema_y[0] ),
    .B2(net199),
    .X(_0262_));
 sky130_fd_sc_hd__xnor2_2 _3935_ (.A(\ema_y[4] ),
    .B(\ema_x[4] ),
    .Y(_1896_));
 sky130_fd_sc_hd__and2_2 _3936_ (.A(\ema_y[1] ),
    .B(_1896_),
    .X(_1897_));
 sky130_fd_sc_hd__xnor2_2 _3937_ (.A(\ema_y[1] ),
    .B(_1896_),
    .Y(_1898_));
 sky130_fd_sc_hd__or2_2 _3938_ (.A(_1890_),
    .B(_1898_),
    .X(_1899_));
 sky130_fd_sc_hd__xnor2_2 _3939_ (.A(_1890_),
    .B(_1898_),
    .Y(_1900_));
 sky130_fd_sc_hd__nand3_2 _3940_ (.A(_1892_),
    .B(_1895_),
    .C(_1900_),
    .Y(_1901_));
 sky130_fd_sc_hd__a21o_2 _3941_ (.A1(_1892_),
    .A2(_1895_),
    .B1(_1900_),
    .X(_1902_));
 sky130_fd_sc_hd__a32o_2 _3942_ (.A1(_1878_),
    .A2(_1901_),
    .A3(_1902_),
    .B1(\ema_y[1] ),
    .B2(net199),
    .X(_0263_));
 sky130_fd_sc_hd__nand2_2 _3943_ (.A(net189),
    .B(\ema_x[5] ),
    .Y(_1903_));
 sky130_fd_sc_hd__xnor2_2 _3944_ (.A(\ema_y[5] ),
    .B(\ema_x[5] ),
    .Y(_1904_));
 sky130_fd_sc_hd__nand2_2 _3945_ (.A(\ema_y[2] ),
    .B(_1904_),
    .Y(_1905_));
 sky130_fd_sc_hd__or2_2 _3946_ (.A(\ema_y[2] ),
    .B(_1904_),
    .X(_1906_));
 sky130_fd_sc_hd__nand2_2 _3947_ (.A(_1905_),
    .B(_1906_),
    .Y(_1907_));
 sky130_fd_sc_hd__a21o_2 _3948_ (.A1(_0742_),
    .A2(\ema_x[4] ),
    .B1(_1897_),
    .X(_1908_));
 sky130_fd_sc_hd__and3_2 _3949_ (.A(_1905_),
    .B(_1906_),
    .C(_1908_),
    .X(_1909_));
 sky130_fd_sc_hd__xor2_2 _3950_ (.A(_1907_),
    .B(_1908_),
    .X(_1910_));
 sky130_fd_sc_hd__a21oi_2 _3951_ (.A1(_1899_),
    .A2(_1902_),
    .B1(_1910_),
    .Y(_1911_));
 sky130_fd_sc_hd__a311o_2 _3952_ (.A1(_1899_),
    .A2(_1902_),
    .A3(_1910_),
    .B1(_1876_),
    .C1(net199),
    .X(_1912_));
 sky130_fd_sc_hd__a2bb2o_2 _3953_ (.A1_N(_1912_),
    .A2_N(_1911_),
    .B1(\ema_y[2] ),
    .B2(net199),
    .X(_0264_));
 sky130_fd_sc_hd__nand2_2 _3954_ (.A(_0740_),
    .B(\ema_x[6] ),
    .Y(_1913_));
 sky130_fd_sc_hd__xnor2_2 _3955_ (.A(net207),
    .B(\ema_x[6] ),
    .Y(_1914_));
 sky130_fd_sc_hd__nand2_2 _3956_ (.A(\ema_y[3] ),
    .B(_1914_),
    .Y(_1915_));
 sky130_fd_sc_hd__or2_2 _3957_ (.A(\ema_y[3] ),
    .B(_1914_),
    .X(_1916_));
 sky130_fd_sc_hd__nand2_2 _3958_ (.A(_1915_),
    .B(_1916_),
    .Y(_1917_));
 sky130_fd_sc_hd__a21oi_2 _3959_ (.A1(_1903_),
    .A2(_1905_),
    .B1(_1917_),
    .Y(_1918_));
 sky130_fd_sc_hd__and3_2 _3960_ (.A(_1903_),
    .B(_1905_),
    .C(_1917_),
    .X(_1919_));
 sky130_fd_sc_hd__or2_2 _3961_ (.A(_1918_),
    .B(_1919_),
    .X(_1920_));
 sky130_fd_sc_hd__or3b_2 _3962_ (.A(_1909_),
    .B(_1911_),
    .C_N(_1920_),
    .X(_1921_));
 sky130_fd_sc_hd__o21ba_2 _3963_ (.A1(_1909_),
    .A2(_1911_),
    .B1_N(_1920_),
    .X(_1922_));
 sky130_fd_sc_hd__nand2_2 _3964_ (.A(_1878_),
    .B(_1921_),
    .Y(_1923_));
 sky130_fd_sc_hd__a2bb2o_2 _3965_ (.A1_N(_1923_),
    .A2_N(_1922_),
    .B1(\ema_y[3] ),
    .B2(net199),
    .X(_0265_));
 sky130_fd_sc_hd__xnor2_2 _3966_ (.A(\ema_y[7] ),
    .B(\ema_x[7] ),
    .Y(_1924_));
 sky130_fd_sc_hd__and2_2 _3967_ (.A(\ema_y[4] ),
    .B(_1924_),
    .X(_1925_));
 sky130_fd_sc_hd__nor2_2 _3968_ (.A(\ema_y[4] ),
    .B(_1924_),
    .Y(_1926_));
 sky130_fd_sc_hd__or2_2 _3969_ (.A(_1925_),
    .B(_1926_),
    .X(_1927_));
 sky130_fd_sc_hd__a21o_2 _3970_ (.A1(_1913_),
    .A2(_1915_),
    .B1(_1927_),
    .X(_1928_));
 sky130_fd_sc_hd__nand3_2 _3971_ (.A(_1913_),
    .B(_1915_),
    .C(_1927_),
    .Y(_1929_));
 sky130_fd_sc_hd__nand2_2 _3972_ (.A(_1928_),
    .B(_1929_),
    .Y(_1930_));
 sky130_fd_sc_hd__o21bai_2 _3973_ (.A1(_1918_),
    .A2(_1922_),
    .B1_N(_1930_),
    .Y(_1931_));
 sky130_fd_sc_hd__or3b_2 _3974_ (.A(_1918_),
    .B(_1922_),
    .C_N(_1930_),
    .X(_1932_));
 sky130_fd_sc_hd__and2_2 _3975_ (.A(_1931_),
    .B(_1932_),
    .X(_1933_));
 sky130_fd_sc_hd__mux2_1 _3976_ (.A0(\ema_x[4] ),
    .A1(_1933_),
    .S(net178),
    .X(_1934_));
 sky130_fd_sc_hd__mux2_1 _3977_ (.A0(\ema_y[4] ),
    .A1(_1934_),
    .S(net201),
    .X(_0266_));
 sky130_fd_sc_hd__nand2_2 _3978_ (.A(_0738_),
    .B(\ema_x[8] ),
    .Y(_1935_));
 sky130_fd_sc_hd__or2_2 _3979_ (.A(_0738_),
    .B(\ema_x[8] ),
    .X(_1936_));
 sky130_fd_sc_hd__nand2_2 _3980_ (.A(_1935_),
    .B(_1936_),
    .Y(_1937_));
 sky130_fd_sc_hd__xnor2_2 _3981_ (.A(net189),
    .B(_1937_),
    .Y(_1938_));
 sky130_fd_sc_hd__a21o_2 _3982_ (.A1(_0739_),
    .A2(\ema_x[7] ),
    .B1(_1925_),
    .X(_1939_));
 sky130_fd_sc_hd__nand2b_2 _3983_ (.A_N(_1938_),
    .B(_1939_),
    .Y(_1940_));
 sky130_fd_sc_hd__xor2_2 _3984_ (.A(_1938_),
    .B(_1939_),
    .X(_1941_));
 sky130_fd_sc_hd__a21o_2 _3985_ (.A1(_1928_),
    .A2(_1931_),
    .B1(_1941_),
    .X(_1942_));
 sky130_fd_sc_hd__nand3_2 _3986_ (.A(_1928_),
    .B(_1931_),
    .C(_1941_),
    .Y(_1943_));
 sky130_fd_sc_hd__and2_2 _3987_ (.A(_1942_),
    .B(_1943_),
    .X(_1944_));
 sky130_fd_sc_hd__mux2_1 _3988_ (.A0(\ema_x[5] ),
    .A1(_1944_),
    .S(net178),
    .X(_1945_));
 sky130_fd_sc_hd__mux2_1 _3989_ (.A0(\ema_y[5] ),
    .A1(_1945_),
    .S(ema_valid),
    .X(_0267_));
 sky130_fd_sc_hd__nand2_2 _3990_ (.A(_0737_),
    .B(\ema_x[9] ),
    .Y(_1946_));
 sky130_fd_sc_hd__or2_2 _3991_ (.A(_0737_),
    .B(\ema_x[9] ),
    .X(_1947_));
 sky130_fd_sc_hd__nand3_2 _3992_ (.A(net207),
    .B(_1946_),
    .C(_1947_),
    .Y(_1948_));
 sky130_fd_sc_hd__a21o_2 _3993_ (.A1(_1946_),
    .A2(_1947_),
    .B1(net207),
    .X(_1949_));
 sky130_fd_sc_hd__nand2_2 _3994_ (.A(_1948_),
    .B(_1949_),
    .Y(_1950_));
 sky130_fd_sc_hd__o21a_2 _3995_ (.A1(_0741_),
    .A2(_1937_),
    .B1(_1935_),
    .X(_1951_));
 sky130_fd_sc_hd__xnor2_2 _3996_ (.A(_1950_),
    .B(_1951_),
    .Y(_1952_));
 sky130_fd_sc_hd__and3_2 _3997_ (.A(_1940_),
    .B(_1942_),
    .C(_1952_),
    .X(_1953_));
 sky130_fd_sc_hd__a211o_2 _3998_ (.A1(_1928_),
    .A2(_1931_),
    .B1(_1941_),
    .C1(_1952_),
    .X(_1954_));
 sky130_fd_sc_hd__nor2_2 _3999_ (.A(_1940_),
    .B(_1952_),
    .Y(_1955_));
 sky130_fd_sc_hd__or2_2 _4000_ (.A(_1876_),
    .B(_1955_),
    .X(_1956_));
 sky130_fd_sc_hd__or3b_2 _4001_ (.A(_1953_),
    .B(_1956_),
    .C_N(_1954_),
    .X(_1957_));
 sky130_fd_sc_hd__a21oi_2 _4002_ (.A1(\ema_x[6] ),
    .A2(_1876_),
    .B1(net199),
    .Y(_1958_));
 sky130_fd_sc_hd__o2bb2a_2 _4003_ (.A1_N(_1957_),
    .A2_N(_1958_),
    .B1(ema_valid),
    .B2(net726),
    .X(_0268_));
 sky130_fd_sc_hd__o21ba_2 _4004_ (.A1(_1950_),
    .A2(_1951_),
    .B1_N(_1955_),
    .X(_1959_));
 sky130_fd_sc_hd__nand2_2 _4005_ (.A(net193),
    .B(\ema_x[10] ),
    .Y(_1960_));
 sky130_fd_sc_hd__or2_2 _4006_ (.A(_0736_),
    .B(\ema_x[10] ),
    .X(_1961_));
 sky130_fd_sc_hd__nand3_2 _4007_ (.A(\ema_y[7] ),
    .B(_1960_),
    .C(_1961_),
    .Y(_1962_));
 sky130_fd_sc_hd__a21o_2 _4008_ (.A1(_1960_),
    .A2(_1961_),
    .B1(\ema_y[7] ),
    .X(_1963_));
 sky130_fd_sc_hd__nand2_2 _4009_ (.A(_1962_),
    .B(_1963_),
    .Y(_1964_));
 sky130_fd_sc_hd__a21oi_2 _4010_ (.A1(_1946_),
    .A2(_1948_),
    .B1(_1964_),
    .Y(_1965_));
 sky130_fd_sc_hd__nand3_2 _4011_ (.A(_1946_),
    .B(_1948_),
    .C(_1964_),
    .Y(_1966_));
 sky130_fd_sc_hd__nand2b_2 _4012_ (.A_N(_1965_),
    .B(_1966_),
    .Y(_1967_));
 sky130_fd_sc_hd__a21oi_2 _4013_ (.A1(_1954_),
    .A2(_1959_),
    .B1(_1967_),
    .Y(_1968_));
 sky130_fd_sc_hd__and3_2 _4014_ (.A(_1954_),
    .B(_1959_),
    .C(_1967_),
    .X(_1969_));
 sky130_fd_sc_hd__nor2_2 _4015_ (.A(_1968_),
    .B(_1969_),
    .Y(_1970_));
 sky130_fd_sc_hd__mux2_1 _4016_ (.A0(\ema_x[7] ),
    .A1(_1970_),
    .S(net178),
    .X(_1971_));
 sky130_fd_sc_hd__mux2_1 _4017_ (.A0(\ema_y[7] ),
    .A1(_1971_),
    .S(ema_valid),
    .X(_0269_));
 sky130_fd_sc_hd__and2_2 _4018_ (.A(net194),
    .B(\ema_x[11] ),
    .X(_1972_));
 sky130_fd_sc_hd__nor2_2 _4019_ (.A(_0735_),
    .B(\ema_x[11] ),
    .Y(_1973_));
 sky130_fd_sc_hd__nor2_2 _4020_ (.A(_1972_),
    .B(_1973_),
    .Y(_1974_));
 sky130_fd_sc_hd__xnor2_2 _4021_ (.A(\ema_y[8] ),
    .B(_1974_),
    .Y(_1975_));
 sky130_fd_sc_hd__a21o_2 _4022_ (.A1(_1960_),
    .A2(_1962_),
    .B1(_1975_),
    .X(_1976_));
 sky130_fd_sc_hd__nand3_2 _4023_ (.A(_1960_),
    .B(_1962_),
    .C(_1975_),
    .Y(_1977_));
 sky130_fd_sc_hd__nand2_2 _4024_ (.A(_1976_),
    .B(_1977_),
    .Y(_1978_));
 sky130_fd_sc_hd__o21a_2 _4025_ (.A1(_1965_),
    .A2(_1968_),
    .B1(_1978_),
    .X(_1979_));
 sky130_fd_sc_hd__o31ai_2 _4026_ (.A1(_1965_),
    .A2(_1968_),
    .A3(_1978_),
    .B1(_1875_),
    .Y(_1980_));
 sky130_fd_sc_hd__o221a_2 _4027_ (.A1(\ema_x[8] ),
    .A2(_1875_),
    .B1(_1979_),
    .B2(_1980_),
    .C1(ema_valid),
    .X(_1981_));
 sky130_fd_sc_hd__a21o_2 _4028_ (.A1(net198),
    .A2(\ema_y[8] ),
    .B1(_1981_),
    .X(_0270_));
 sky130_fd_sc_hd__nand2_2 _4029_ (.A(_0733_),
    .B(\ema_x[12] ),
    .Y(_1982_));
 sky130_fd_sc_hd__or2_2 _4030_ (.A(_0733_),
    .B(\ema_x[12] ),
    .X(_1983_));
 sky130_fd_sc_hd__nand3_2 _4031_ (.A(\ema_y[9] ),
    .B(_1982_),
    .C(_1983_),
    .Y(_1984_));
 sky130_fd_sc_hd__a21o_2 _4032_ (.A1(_1982_),
    .A2(_1983_),
    .B1(\ema_y[9] ),
    .X(_1985_));
 sky130_fd_sc_hd__nand2_2 _4033_ (.A(_1984_),
    .B(_1985_),
    .Y(_1986_));
 sky130_fd_sc_hd__a21oi_2 _4034_ (.A1(\ema_y[8] ),
    .A2(_1974_),
    .B1(_1972_),
    .Y(_1987_));
 sky130_fd_sc_hd__or2_2 _4035_ (.A(_1986_),
    .B(_1987_),
    .X(_1988_));
 sky130_fd_sc_hd__nand2_2 _4036_ (.A(_1986_),
    .B(_1987_),
    .Y(_1989_));
 sky130_fd_sc_hd__nand2_2 _4037_ (.A(_1988_),
    .B(_1989_),
    .Y(_1990_));
 sky130_fd_sc_hd__nand2_2 _4038_ (.A(_1965_),
    .B(_1977_),
    .Y(_1991_));
 sky130_fd_sc_hd__nand2_2 _4039_ (.A(_1966_),
    .B(_1977_),
    .Y(_1992_));
 sky130_fd_sc_hd__a31o_2 _4040_ (.A1(_1954_),
    .A2(_1959_),
    .A3(_1991_),
    .B1(_1992_),
    .X(_1993_));
 sky130_fd_sc_hd__a21o_2 _4041_ (.A1(_1976_),
    .A2(_1993_),
    .B1(_1990_),
    .X(_1994_));
 sky130_fd_sc_hd__nand3_2 _4042_ (.A(_1976_),
    .B(_1990_),
    .C(_1993_),
    .Y(_1995_));
 sky130_fd_sc_hd__a21o_2 _4043_ (.A1(_1994_),
    .A2(_1995_),
    .B1(net177),
    .X(_1996_));
 sky130_fd_sc_hd__o21a_2 _4044_ (.A1(\ema_x[9] ),
    .A2(net178),
    .B1(net201),
    .X(_1997_));
 sky130_fd_sc_hd__a22o_2 _4045_ (.A1(net198),
    .A2(\ema_y[9] ),
    .B1(_1996_),
    .B2(_1997_),
    .X(_0271_));
 sky130_fd_sc_hd__and2_2 _4046_ (.A(_0731_),
    .B(\ema_x[13] ),
    .X(_1998_));
 sky130_fd_sc_hd__nor2_2 _4047_ (.A(_0731_),
    .B(\ema_x[13] ),
    .Y(_1999_));
 sky130_fd_sc_hd__nor2_2 _4048_ (.A(_1998_),
    .B(_1999_),
    .Y(_2000_));
 sky130_fd_sc_hd__xnor2_2 _4049_ (.A(\ema_y[10] ),
    .B(_2000_),
    .Y(_2001_));
 sky130_fd_sc_hd__a21oi_2 _4050_ (.A1(_1982_),
    .A2(_1984_),
    .B1(_2001_),
    .Y(_2002_));
 sky130_fd_sc_hd__and3_2 _4051_ (.A(_1982_),
    .B(_1984_),
    .C(_2001_),
    .X(_2003_));
 sky130_fd_sc_hd__or2_2 _4052_ (.A(_2002_),
    .B(_2003_),
    .X(_2004_));
 sky130_fd_sc_hd__a211oi_2 _4053_ (.A1(_1976_),
    .A2(_1993_),
    .B1(_2004_),
    .C1(_1990_),
    .Y(_2005_));
 sky130_fd_sc_hd__nor2_2 _4054_ (.A(_1988_),
    .B(_2004_),
    .Y(_2006_));
 sky130_fd_sc_hd__a311o_2 _4055_ (.A1(_1988_),
    .A2(_1994_),
    .A3(_2004_),
    .B1(_2005_),
    .C1(net177),
    .X(_2007_));
 sky130_fd_sc_hd__a2bb2o_2 _4056_ (.A1_N(_2006_),
    .A2_N(_2007_),
    .B1(\ema_x[10] ),
    .B2(net177),
    .X(_2008_));
 sky130_fd_sc_hd__mux2_1 _4057_ (.A0(\ema_y[10] ),
    .A1(_2008_),
    .S(net201),
    .X(_0272_));
 sky130_fd_sc_hd__nand2_2 _4058_ (.A(_0730_),
    .B(\ema_y[11] ),
    .Y(_2009_));
 sky130_fd_sc_hd__xnor2_2 _4059_ (.A(\ema_y[14] ),
    .B(\ema_y[11] ),
    .Y(_2010_));
 sky130_fd_sc_hd__nand2_2 _4060_ (.A(\u_ema.x[14] ),
    .B(_2010_),
    .Y(_2011_));
 sky130_fd_sc_hd__xnor2_2 _4061_ (.A(\u_ema.x[14] ),
    .B(_2010_),
    .Y(_2012_));
 sky130_fd_sc_hd__a21oi_2 _4062_ (.A1(\ema_y[10] ),
    .A2(_2000_),
    .B1(_1998_),
    .Y(_2013_));
 sky130_fd_sc_hd__nor2_2 _4063_ (.A(_2012_),
    .B(_2013_),
    .Y(_2014_));
 sky130_fd_sc_hd__nand2_2 _4064_ (.A(_2012_),
    .B(_2013_),
    .Y(_2015_));
 sky130_fd_sc_hd__nand2b_2 _4065_ (.A_N(_2014_),
    .B(_2015_),
    .Y(_2016_));
 sky130_fd_sc_hd__nor2_2 _4066_ (.A(_2002_),
    .B(_2006_),
    .Y(_2017_));
 sky130_fd_sc_hd__inv_2 _4067_ (.A(_2017_),
    .Y(_2018_));
 sky130_fd_sc_hd__or2_2 _4068_ (.A(_2005_),
    .B(_2018_),
    .X(_2019_));
 sky130_fd_sc_hd__xnor2_2 _4069_ (.A(_2016_),
    .B(_2019_),
    .Y(_2020_));
 sky130_fd_sc_hd__mux2_1 _4070_ (.A0(\ema_x[11] ),
    .A1(_2020_),
    .S(net178),
    .X(_2021_));
 sky130_fd_sc_hd__mux2_1 _4071_ (.A0(\ema_y[11] ),
    .A1(_2021_),
    .S(net201),
    .X(_0273_));
 sky130_fd_sc_hd__a21o_2 _4072_ (.A1(_2015_),
    .A2(_2019_),
    .B1(_2014_),
    .X(_2022_));
 sky130_fd_sc_hd__xnor2_2 _4073_ (.A(net205),
    .B(\ema_y[12] ),
    .Y(_2023_));
 sky130_fd_sc_hd__nand2_2 _4074_ (.A(\u_ema.x[15] ),
    .B(_2023_),
    .Y(_2024_));
 sky130_fd_sc_hd__or2_2 _4075_ (.A(\u_ema.x[15] ),
    .B(_2023_),
    .X(_2025_));
 sky130_fd_sc_hd__nand2_2 _4076_ (.A(_2024_),
    .B(_2025_),
    .Y(_2026_));
 sky130_fd_sc_hd__a21oi_2 _4077_ (.A1(_2009_),
    .A2(_2011_),
    .B1(_2026_),
    .Y(_2027_));
 sky130_fd_sc_hd__nand3_2 _4078_ (.A(_2009_),
    .B(_2011_),
    .C(_2026_),
    .Y(_2028_));
 sky130_fd_sc_hd__nand2b_2 _4079_ (.A_N(_2027_),
    .B(_2028_),
    .Y(_2029_));
 sky130_fd_sc_hd__a21oi_2 _4080_ (.A1(_2022_),
    .A2(_2029_),
    .B1(net177),
    .Y(_2030_));
 sky130_fd_sc_hd__o21ai_2 _4081_ (.A1(_2022_),
    .A2(_2029_),
    .B1(_2030_),
    .Y(_2031_));
 sky130_fd_sc_hd__o21a_2 _4082_ (.A1(\ema_x[12] ),
    .A2(net178),
    .B1(net201),
    .X(_2032_));
 sky130_fd_sc_hd__a22o_2 _4083_ (.A1(net198),
    .A2(\ema_y[12] ),
    .B1(_2031_),
    .B2(_2032_),
    .X(_0274_));
 sky130_fd_sc_hd__xnor2_2 _4084_ (.A(net205),
    .B(\ema_y[13] ),
    .Y(_2033_));
 sky130_fd_sc_hd__nand2_2 _4085_ (.A(\u_ema.x[15] ),
    .B(_2033_),
    .Y(_2034_));
 sky130_fd_sc_hd__or2_2 _4086_ (.A(\u_ema.x[15] ),
    .B(_2033_),
    .X(_2035_));
 sky130_fd_sc_hd__nand2_2 _4087_ (.A(_2034_),
    .B(_2035_),
    .Y(_2036_));
 sky130_fd_sc_hd__o21a_2 _4088_ (.A1(net205),
    .A2(_0733_),
    .B1(_2024_),
    .X(_2037_));
 sky130_fd_sc_hd__xnor2_2 _4089_ (.A(_2036_),
    .B(_2037_),
    .Y(_2038_));
 sky130_fd_sc_hd__nor2_2 _4090_ (.A(_2016_),
    .B(_2029_),
    .Y(_2039_));
 sky130_fd_sc_hd__and2_2 _4091_ (.A(_2018_),
    .B(_2039_),
    .X(_2040_));
 sky130_fd_sc_hd__a21o_2 _4092_ (.A1(_2014_),
    .A2(_2028_),
    .B1(_2027_),
    .X(_2041_));
 sky130_fd_sc_hd__a211o_2 _4093_ (.A1(_2005_),
    .A2(_2039_),
    .B1(_2040_),
    .C1(_2041_),
    .X(_2042_));
 sky130_fd_sc_hd__nand2b_2 _4094_ (.A_N(_2038_),
    .B(_2042_),
    .Y(_2043_));
 sky130_fd_sc_hd__xnor2_2 _4095_ (.A(_2038_),
    .B(_2042_),
    .Y(_2044_));
 sky130_fd_sc_hd__mux2_1 _4096_ (.A0(\ema_x[13] ),
    .A1(_2044_),
    .S(net178),
    .X(_2045_));
 sky130_fd_sc_hd__mux2_1 _4097_ (.A0(\ema_y[13] ),
    .A1(_2045_),
    .S(net201),
    .X(_0275_));
 sky130_fd_sc_hd__o21a_2 _4098_ (.A1(net205),
    .A2(_0731_),
    .B1(_2034_),
    .X(_2046_));
 sky130_fd_sc_hd__xnor2_2 _4099_ (.A(net205),
    .B(\ema_y[14] ),
    .Y(_2047_));
 sky130_fd_sc_hd__xnor2_2 _4100_ (.A(\u_ema.x[15] ),
    .B(_2047_),
    .Y(_2048_));
 sky130_fd_sc_hd__or2_2 _4101_ (.A(_2046_),
    .B(_2048_),
    .X(_2049_));
 sky130_fd_sc_hd__nand2_2 _4102_ (.A(_2046_),
    .B(_2048_),
    .Y(_2050_));
 sky130_fd_sc_hd__nand2_2 _4103_ (.A(_2049_),
    .B(_2050_),
    .Y(_2051_));
 sky130_fd_sc_hd__o21a_2 _4104_ (.A1(_2036_),
    .A2(_2037_),
    .B1(_2043_),
    .X(_2052_));
 sky130_fd_sc_hd__nand2_2 _4105_ (.A(_2051_),
    .B(_2052_),
    .Y(_2053_));
 sky130_fd_sc_hd__o211a_2 _4106_ (.A1(_2051_),
    .A2(_2052_),
    .B1(_2053_),
    .C1(net178),
    .X(_2054_));
 sky130_fd_sc_hd__a21o_2 _4107_ (.A1(\u_ema.x[14] ),
    .A2(net177),
    .B1(net198),
    .X(_2055_));
 sky130_fd_sc_hd__o22a_2 _4108_ (.A1(net201),
    .A2(\ema_y[14] ),
    .B1(_2054_),
    .B2(_2055_),
    .X(_0276_));
 sky130_fd_sc_hd__o31a_2 _4109_ (.A1(net205),
    .A2(_0730_),
    .A3(\u_ema.x[15] ),
    .B1(_2049_),
    .X(_2056_));
 sky130_fd_sc_hd__o211a_2 _4110_ (.A1(_2051_),
    .A2(_2052_),
    .B1(_2056_),
    .C1(net178),
    .X(_2057_));
 sky130_fd_sc_hd__a21o_2 _4111_ (.A1(net205),
    .A2(_0730_),
    .B1(net177),
    .X(_2058_));
 sky130_fd_sc_hd__a21o_2 _4112_ (.A1(\u_ema.x[15] ),
    .A2(_2058_),
    .B1(net198),
    .X(_2059_));
 sky130_fd_sc_hd__o22a_2 _4113_ (.A1(net201),
    .A2(net205),
    .B1(_2057_),
    .B2(_2059_),
    .X(_0277_));
 sky130_fd_sc_hd__a22o_2 _4114_ (.A1(net452),
    .A2(net166),
    .B1(_1679_),
    .B2(i2c_err_nack),
    .X(_0278_));
 sky130_fd_sc_hd__a22o_2 _4115_ (.A1(net664),
    .A2(net166),
    .B1(_1679_),
    .B2(net667),
    .X(_0279_));
 sky130_fd_sc_hd__mux2_1 _4116_ (.A0(\i2c_temp_word[4] ),
    .A1(net360),
    .S(net166),
    .X(_0280_));
 sky130_fd_sc_hd__mux2_1 _4117_ (.A0(net623),
    .A1(net531),
    .S(net166),
    .X(_0281_));
 sky130_fd_sc_hd__mux2_1 _4118_ (.A0(\i2c_temp_word[6] ),
    .A1(net412),
    .S(net166),
    .X(_0282_));
 sky130_fd_sc_hd__mux2_1 _4119_ (.A0(net602),
    .A1(net631),
    .S(net166),
    .X(_0283_));
 sky130_fd_sc_hd__mux2_1 _4120_ (.A0(net465),
    .A1(net603),
    .S(net167),
    .X(_0284_));
 sky130_fd_sc_hd__mux2_1 _4121_ (.A0(\i2c_temp_word[9] ),
    .A1(net570),
    .S(net166),
    .X(_0285_));
 sky130_fd_sc_hd__mux2_1 _4122_ (.A0(\i2c_temp_word[10] ),
    .A1(net505),
    .S(net167),
    .X(_0286_));
 sky130_fd_sc_hd__mux2_1 _4123_ (.A0(\i2c_temp_word[11] ),
    .A1(net448),
    .S(net166),
    .X(_0287_));
 sky130_fd_sc_hd__mux2_1 _4124_ (.A0(\i2c_temp_word[12] ),
    .A1(net367),
    .S(net167),
    .X(_0288_));
 sky130_fd_sc_hd__mux2_1 _4125_ (.A0(\i2c_temp_word[13] ),
    .A1(net365),
    .S(net167),
    .X(_0289_));
 sky130_fd_sc_hd__mux2_1 _4126_ (.A0(\i2c_temp_word[14] ),
    .A1(net415),
    .S(net167),
    .X(_0290_));
 sky130_fd_sc_hd__mux2_1 _4127_ (.A0(\i2c_temp_word[15] ),
    .A1(net579),
    .S(net167),
    .X(_0291_));
 sky130_fd_sc_hd__or3_2 _4128_ (.A(\u_i2c.byte_step[2] ),
    .B(\u_i2c.byte_step[0] ),
    .C(_0855_),
    .X(_2060_));
 sky130_fd_sc_hd__a31o_2 _4129_ (.A1(\u_i2c.state[0] ),
    .A2(\u_i2c.state[1] ),
    .A3(\u_i2c.state[2] ),
    .B1(\u_i2c.state[3] ),
    .X(_2061_));
 sky130_fd_sc_hd__o221ai_2 _4130_ (.A1(_1668_),
    .A2(_1701_),
    .B1(_2060_),
    .B2(\u_i2c.ack_bit ),
    .C1(_1673_),
    .Y(_2062_));
 sky130_fd_sc_hd__a211o_2 _4131_ (.A1(_0863_),
    .A2(_1702_),
    .B1(_2061_),
    .C1(_2062_),
    .X(_2063_));
 sky130_fd_sc_hd__or4_2 _4132_ (.A(_0871_),
    .B(_0890_),
    .C(_1690_),
    .D(_2063_),
    .X(_2064_));
 sky130_fd_sc_hd__nor2_2 _4133_ (.A(_1701_),
    .B(_2064_),
    .Y(_2065_));
 sky130_fd_sc_hd__mux2_1 _4134_ (.A0(_2065_),
    .A1(_2064_),
    .S(net901),
    .X(_0292_));
 sky130_fd_sc_hd__or2_2 _4135_ (.A(\u_i2c.bit_idx[0] ),
    .B(\u_i2c.bit_idx[1] ),
    .X(_2066_));
 sky130_fd_sc_hd__a32o_2 _4136_ (.A1(_1666_),
    .A2(_2065_),
    .A3(_2066_),
    .B1(_2064_),
    .B2(net809),
    .X(_0293_));
 sky130_fd_sc_hd__and2_2 _4137_ (.A(_1667_),
    .B(_1702_),
    .X(_2067_));
 sky130_fd_sc_hd__o21ba_2 _4138_ (.A1(_1666_),
    .A2(_2064_),
    .B1_N(\u_i2c.bit_idx[2] ),
    .X(_2068_));
 sky130_fd_sc_hd__o21ba_2 _4139_ (.A1(_2064_),
    .A2(_2067_),
    .B1_N(_2068_),
    .X(_0294_));
 sky130_fd_sc_hd__o21a_2 _4140_ (.A1(_2064_),
    .A2(_2067_),
    .B1(net409),
    .X(_0295_));
 sky130_fd_sc_hd__or4_2 _4141_ (.A(_0854_),
    .B(_0874_),
    .C(_1672_),
    .D(_1702_),
    .X(_2069_));
 sky130_fd_sc_hd__o221a_2 _4142_ (.A1(_0763_),
    .A2(_0855_),
    .B1(_0875_),
    .B2(\u_i2c.byte_step[4] ),
    .C1(_2060_),
    .X(_2070_));
 sky130_fd_sc_hd__o2111a_2 _4143_ (.A1(_1668_),
    .A2(_1701_),
    .B1(_2069_),
    .C1(_2070_),
    .D1(net100),
    .X(_2071_));
 sky130_fd_sc_hd__a21bo_2 _4144_ (.A1(\u_i2c.rx_bit ),
    .A2(net164),
    .B1_N(_1671_),
    .X(_2072_));
 sky130_fd_sc_hd__mux2_1 _4145_ (.A0(net746),
    .A1(_2072_),
    .S(_2071_),
    .X(_0296_));
 sky130_fd_sc_hd__a22o_2 _4146_ (.A1(\u_i2c.rx_byte[1] ),
    .A2(_1702_),
    .B1(_1703_),
    .B2(net372),
    .X(_2073_));
 sky130_fd_sc_hd__mux2_1 _4147_ (.A0(net519),
    .A1(_2073_),
    .S(_2071_),
    .X(_0297_));
 sky130_fd_sc_hd__a22o_2 _4148_ (.A1(\u_i2c.rx_byte[2] ),
    .A2(_1702_),
    .B1(_1703_),
    .B2(net390),
    .X(_2074_));
 sky130_fd_sc_hd__mux2_1 _4149_ (.A0(net624),
    .A1(_2074_),
    .S(_2071_),
    .X(_0298_));
 sky130_fd_sc_hd__a22o_2 _4150_ (.A1(\u_i2c.rx_byte[3] ),
    .A2(_1702_),
    .B1(_1703_),
    .B2(net374),
    .X(_2075_));
 sky130_fd_sc_hd__mux2_1 _4151_ (.A0(net477),
    .A1(_2075_),
    .S(_2071_),
    .X(_0299_));
 sky130_fd_sc_hd__a22o_2 _4152_ (.A1(\u_i2c.rx_byte[4] ),
    .A2(_1702_),
    .B1(_1703_),
    .B2(net380),
    .X(_2076_));
 sky130_fd_sc_hd__mux2_1 _4153_ (.A0(net591),
    .A1(_2076_),
    .S(_2071_),
    .X(_0300_));
 sky130_fd_sc_hd__a22o_2 _4154_ (.A1(\u_i2c.rx_byte[5] ),
    .A2(_1702_),
    .B1(_1703_),
    .B2(net381),
    .X(_2077_));
 sky130_fd_sc_hd__mux2_1 _4155_ (.A0(net497),
    .A1(_2077_),
    .S(_2071_),
    .X(_0301_));
 sky130_fd_sc_hd__a22o_2 _4156_ (.A1(\u_i2c.rx_byte[6] ),
    .A2(_1702_),
    .B1(_1703_),
    .B2(net369),
    .X(_2078_));
 sky130_fd_sc_hd__mux2_1 _4157_ (.A0(net830),
    .A1(_2078_),
    .S(_2071_),
    .X(_0302_));
 sky130_fd_sc_hd__a22o_2 _4158_ (.A1(\u_i2c.rx_byte[7] ),
    .A2(_1702_),
    .B1(_1703_),
    .B2(net385),
    .X(_2079_));
 sky130_fd_sc_hd__mux2_1 _4159_ (.A0(net677),
    .A1(_2079_),
    .S(_2071_),
    .X(_0303_));
 sky130_fd_sc_hd__nand3_2 _4160_ (.A(\u_i2c.byte_step[4] ),
    .B(_1669_),
    .C(net164),
    .Y(_2080_));
 sky130_fd_sc_hd__mux2_1 _4161_ (.A0(net713),
    .A1(net603),
    .S(_2080_),
    .X(_0304_));
 sky130_fd_sc_hd__mux2_1 _4162_ (.A0(\u_i2c.rx_byte[1] ),
    .A1(net570),
    .S(_2080_),
    .X(_0305_));
 sky130_fd_sc_hd__mux2_1 _4163_ (.A0(net519),
    .A1(net505),
    .S(_2080_),
    .X(_0306_));
 sky130_fd_sc_hd__mux2_1 _4164_ (.A0(net624),
    .A1(net448),
    .S(_2080_),
    .X(_0307_));
 sky130_fd_sc_hd__mux2_1 _4165_ (.A0(net477),
    .A1(net367),
    .S(_2080_),
    .X(_0308_));
 sky130_fd_sc_hd__mux2_1 _4166_ (.A0(net591),
    .A1(net365),
    .S(_2080_),
    .X(_0309_));
 sky130_fd_sc_hd__mux2_1 _4167_ (.A0(net497),
    .A1(net415),
    .S(_2080_),
    .X(_0310_));
 sky130_fd_sc_hd__mux2_1 _4168_ (.A0(\u_i2c.rx_byte[7] ),
    .A1(net579),
    .S(_2080_),
    .X(_0311_));
 sky130_fd_sc_hd__and3b_2 _4169_ (.A_N(\u_i2c.byte_step[4] ),
    .B(_1669_),
    .C(net164),
    .X(_2081_));
 sky130_fd_sc_hd__mux2_1 _4170_ (.A0(net360),
    .A1(net477),
    .S(_2081_),
    .X(_0312_));
 sky130_fd_sc_hd__mux2_1 _4171_ (.A0(net531),
    .A1(\u_i2c.rx_byte[5] ),
    .S(_2081_),
    .X(_0313_));
 sky130_fd_sc_hd__mux2_1 _4172_ (.A0(net412),
    .A1(net497),
    .S(_2081_),
    .X(_0314_));
 sky130_fd_sc_hd__mux2_1 _4173_ (.A0(net631),
    .A1(\u_i2c.rx_byte[7] ),
    .S(_2081_),
    .X(_0315_));
 sky130_fd_sc_hd__a21oi_2 _4174_ (.A1(\u_i2c.state[0] ),
    .A2(_0897_),
    .B1(net745),
    .Y(_2082_));
 sky130_fd_sc_hd__a21oi_2 _4175_ (.A1(net745),
    .A2(_0899_),
    .B1(_2082_),
    .Y(_0316_));
 sky130_fd_sc_hd__a21oi_2 _4176_ (.A1(\u_i2c.attempt[0] ),
    .A2(_0899_),
    .B1(net911),
    .Y(_2083_));
 sky130_fd_sc_hd__a31o_2 _4177_ (.A1(\u_i2c.attempt[1] ),
    .A2(\u_i2c.attempt[0] ),
    .A3(_0897_),
    .B1(net165),
    .X(_2084_));
 sky130_fd_sc_hd__nor2_2 _4178_ (.A(net912),
    .B(_2084_),
    .Y(_0317_));
 sky130_fd_sc_hd__a31o_2 _4179_ (.A1(\u_i2c.attempt[1] ),
    .A2(\u_i2c.attempt[0] ),
    .A3(_0899_),
    .B1(\u_i2c.attempt[2] ),
    .X(_2085_));
 sky130_fd_sc_hd__and3_2 _4180_ (.A(\u_i2c.attempt[2] ),
    .B(\u_i2c.attempt[1] ),
    .C(\u_i2c.attempt[0] ),
    .X(_2086_));
 sky130_fd_sc_hd__inv_2 _4181_ (.A(_2086_),
    .Y(_2087_));
 sky130_fd_sc_hd__o211a_2 _4182_ (.A1(net30),
    .A2(_2087_),
    .B1(_2085_),
    .C1(_0894_),
    .X(_0318_));
 sky130_fd_sc_hd__a21o_2 _4183_ (.A1(_0899_),
    .A2(_2086_),
    .B1(\u_i2c.attempt[3] ),
    .X(_2088_));
 sky130_fd_sc_hd__o311a_2 _4184_ (.A1(_0758_),
    .A2(net30),
    .A3(_2087_),
    .B1(_2088_),
    .C1(_0894_),
    .X(_0319_));
 sky130_fd_sc_hd__and3_2 _4185_ (.A(\u_i2c.attempt[4] ),
    .B(\u_i2c.attempt[3] ),
    .C(_2086_),
    .X(_2089_));
 sky130_fd_sc_hd__and2_2 _4186_ (.A(_0897_),
    .B(_2089_),
    .X(_2090_));
 sky130_fd_sc_hd__nor2_2 _4187_ (.A(net165),
    .B(_2090_),
    .Y(_2091_));
 sky130_fd_sc_hd__a31o_2 _4188_ (.A1(\u_i2c.attempt[3] ),
    .A2(_0899_),
    .A3(_2086_),
    .B1(\u_i2c.attempt[4] ),
    .X(_2092_));
 sky130_fd_sc_hd__and2_2 _4189_ (.A(_2091_),
    .B(_2092_),
    .X(_0320_));
 sky130_fd_sc_hd__nor2_2 _4190_ (.A(\u_i2c.attempt[5] ),
    .B(_0855_),
    .Y(_2093_));
 sky130_fd_sc_hd__o22a_2 _4191_ (.A1(net938),
    .A2(_2090_),
    .B1(_2091_),
    .B2(_2093_),
    .X(_0321_));
 sky130_fd_sc_hd__and3_2 _4192_ (.A(\u_i2c.attempt[6] ),
    .B(\u_i2c.attempt[5] ),
    .C(_2089_),
    .X(_2094_));
 sky130_fd_sc_hd__a21oi_2 _4193_ (.A1(\u_i2c.attempt[5] ),
    .A2(_2089_),
    .B1(\u_i2c.attempt[6] ),
    .Y(_2095_));
 sky130_fd_sc_hd__or4b_2 _4194_ (.A(_0855_),
    .B(_2094_),
    .C(_2095_),
    .D_N(_0897_),
    .X(_2096_));
 sky130_fd_sc_hd__a21bo_2 _4195_ (.A1(net837),
    .A2(net30),
    .B1_N(_2096_),
    .X(_0322_));
 sky130_fd_sc_hd__a21o_2 _4196_ (.A1(_0897_),
    .A2(_2094_),
    .B1(\u_i2c.attempt[7] ),
    .X(_2097_));
 sky130_fd_sc_hd__and2_2 _4197_ (.A(_0894_),
    .B(_2097_),
    .X(_0323_));
 sky130_fd_sc_hd__or4bb_2 _4198_ (.A(\u_i2c.t[0] ),
    .B(\u_i2c.t[2] ),
    .C_N(\u_i2c.t[3] ),
    .D_N(\u_i2c.t[1] ),
    .X(_2098_));
 sky130_fd_sc_hd__nor3_2 _4199_ (.A(_0857_),
    .B(_1696_),
    .C(_2098_),
    .Y(_2099_));
 sky130_fd_sc_hd__nand2_2 _4200_ (.A(_0854_),
    .B(_2099_),
    .Y(_2100_));
 sky130_fd_sc_hd__mux2_1 _4201_ (.A0(net3),
    .A1(\u_i2c.ack_bit ),
    .S(_2100_),
    .X(_0324_));
 sky130_fd_sc_hd__nand2_2 _4202_ (.A(net164),
    .B(_2099_),
    .Y(_2101_));
 sky130_fd_sc_hd__mux2_1 _4203_ (.A0(net3),
    .A1(net713),
    .S(_2101_),
    .X(_0325_));
 sky130_fd_sc_hd__nor2_2 _4204_ (.A(_0889_),
    .B(_0896_),
    .Y(_2102_));
 sky130_fd_sc_hd__o21a_2 _4205_ (.A1(net452),
    .A2(_2102_),
    .B1(_0894_),
    .X(_0326_));
 sky130_fd_sc_hd__nand2_2 _4206_ (.A(net214),
    .B(_0123_),
    .Y(_2103_));
 sky130_fd_sc_hd__mux2_1 _4207_ (.A0(net378),
    .A1(\rx_data[0] ),
    .S(_2103_),
    .X(_0327_));
 sky130_fd_sc_hd__mux2_1 _4208_ (.A0(net590),
    .A1(net538),
    .S(_2103_),
    .X(_0328_));
 sky130_fd_sc_hd__mux2_1 _4209_ (.A0(net636),
    .A1(net490),
    .S(_2103_),
    .X(_0329_));
 sky130_fd_sc_hd__mux2_1 _4210_ (.A0(net406),
    .A1(net593),
    .S(_2103_),
    .X(_0330_));
 sky130_fd_sc_hd__mux2_1 _4211_ (.A0(net376),
    .A1(net562),
    .S(_2103_),
    .X(_0331_));
 sky130_fd_sc_hd__mux2_1 _4212_ (.A0(net418),
    .A1(\u_rx.data[5] ),
    .S(_2103_),
    .X(_0332_));
 sky130_fd_sc_hd__mux2_1 _4213_ (.A0(net394),
    .A1(net662),
    .S(_2103_),
    .X(_0333_));
 sky130_fd_sc_hd__mux2_1 _4214_ (.A0(net581),
    .A1(net512),
    .S(_2103_),
    .X(_0334_));
 sky130_fd_sc_hd__mux2_1 _4215_ (.A0(net590),
    .A1(net378),
    .S(_0847_),
    .X(_0335_));
 sky130_fd_sc_hd__mux2_1 _4216_ (.A0(net636),
    .A1(net590),
    .S(_0847_),
    .X(_0336_));
 sky130_fd_sc_hd__mux2_1 _4217_ (.A0(net406),
    .A1(net636),
    .S(_0847_),
    .X(_0337_));
 sky130_fd_sc_hd__mux2_1 _4218_ (.A0(net376),
    .A1(\u_rx.shreg[3] ),
    .S(_0847_),
    .X(_0338_));
 sky130_fd_sc_hd__mux2_1 _4219_ (.A0(net418),
    .A1(net376),
    .S(_0847_),
    .X(_0339_));
 sky130_fd_sc_hd__mux2_1 _4220_ (.A0(net394),
    .A1(net418),
    .S(_0847_),
    .X(_0340_));
 sky130_fd_sc_hd__mux2_1 _4221_ (.A0(net581),
    .A1(net394),
    .S(_0847_),
    .X(_0341_));
 sky130_fd_sc_hd__mux2_1 _4222_ (.A0(\u_rx.rx_sync ),
    .A1(net581),
    .S(_0847_),
    .X(_0342_));
 sky130_fd_sc_hd__nor2_2 _4223_ (.A(\u_rx.cnt[0] ),
    .B(net33),
    .Y(_2104_));
 sky130_fd_sc_hd__or3_2 _4224_ (.A(\u_rx.state[3] ),
    .B(\u_rx.state[1] ),
    .C(\u_rx.state[2] ),
    .X(_2105_));
 sky130_fd_sc_hd__nand2b_2 _4225_ (.A_N(_0134_),
    .B(_2105_),
    .Y(_2106_));
 sky130_fd_sc_hd__o21bai_2 _4226_ (.A1(\u_rx.state[0] ),
    .A2(_2105_),
    .B1_N(_0134_),
    .Y(_2107_));
 sky130_fd_sc_hd__inv_2 _4227_ (.A(net17),
    .Y(_2108_));
 sky130_fd_sc_hd__o22a_2 _4228_ (.A1(_2104_),
    .A2(_2106_),
    .B1(_2108_),
    .B2(net958),
    .X(_0343_));
 sky130_fd_sc_hd__xor2_2 _4229_ (.A(\u_rx.cnt[0] ),
    .B(\u_rx.cnt[1] ),
    .X(_2109_));
 sky130_fd_sc_hd__a2bb2o_2 _4230_ (.A1_N(_2106_),
    .A2_N(_2109_),
    .B1(net17),
    .B2(\u_rx.cnt[1] ),
    .X(_0344_));
 sky130_fd_sc_hd__o21ai_2 _4231_ (.A1(\u_rx.cnt[0] ),
    .A2(\u_rx.cnt[1] ),
    .B1(\u_rx.cnt[2] ),
    .Y(_2110_));
 sky130_fd_sc_hd__nand2_2 _4232_ (.A(_0796_),
    .B(_2110_),
    .Y(_2111_));
 sky130_fd_sc_hd__nor2_2 _4233_ (.A(net33),
    .B(_2106_),
    .Y(_2112_));
 sky130_fd_sc_hd__a22o_2 _4234_ (.A1(net799),
    .A2(net18),
    .B1(_2111_),
    .B2(_2112_),
    .X(_0345_));
 sky130_fd_sc_hd__nand2_2 _4235_ (.A(\u_rx.cnt[3] ),
    .B(_0796_),
    .Y(_2113_));
 sky130_fd_sc_hd__a21oi_2 _4236_ (.A1(_0797_),
    .A2(_2113_),
    .B1(net33),
    .Y(_2114_));
 sky130_fd_sc_hd__o22a_2 _4237_ (.A1(net725),
    .A2(_2108_),
    .B1(_2114_),
    .B2(_2106_),
    .X(_0346_));
 sky130_fd_sc_hd__o21a_2 _4238_ (.A1(\u_rx.cnt[4] ),
    .A2(_0797_),
    .B1(_2105_),
    .X(_2115_));
 sky130_fd_sc_hd__or2_2 _4239_ (.A(net18),
    .B(_2115_),
    .X(_2116_));
 sky130_fd_sc_hd__o21ai_2 _4240_ (.A1(_0797_),
    .A2(net18),
    .B1(net604),
    .Y(_2117_));
 sky130_fd_sc_hd__nand2_2 _4241_ (.A(_2116_),
    .B(_2117_),
    .Y(_0347_));
 sky130_fd_sc_hd__a2bb2o_2 _4242_ (.A1_N(_0798_),
    .A2_N(_2106_),
    .B1(_2116_),
    .B2(net674),
    .X(_0348_));
 sky130_fd_sc_hd__nand2_2 _4243_ (.A(\u_rx.cnt[6] ),
    .B(_0798_),
    .Y(_2118_));
 sky130_fd_sc_hd__a21oi_2 _4244_ (.A1(_0799_),
    .A2(_2118_),
    .B1(net33),
    .Y(_2119_));
 sky130_fd_sc_hd__o22a_2 _4245_ (.A1(net712),
    .A2(_2108_),
    .B1(_2119_),
    .B2(_2106_),
    .X(_0349_));
 sky130_fd_sc_hd__o21a_2 _4246_ (.A1(\u_rx.cnt[7] ),
    .A2(_0799_),
    .B1(_2105_),
    .X(_2120_));
 sky130_fd_sc_hd__or2_2 _4247_ (.A(net18),
    .B(_2120_),
    .X(_2121_));
 sky130_fd_sc_hd__o21ai_2 _4248_ (.A1(_0799_),
    .A2(net18),
    .B1(net583),
    .Y(_2122_));
 sky130_fd_sc_hd__nand2_2 _4249_ (.A(_2121_),
    .B(_2122_),
    .Y(_0350_));
 sky130_fd_sc_hd__a2bb2o_2 _4250_ (.A1_N(_0800_),
    .A2_N(_2106_),
    .B1(_2121_),
    .B2(net685),
    .X(_0351_));
 sky130_fd_sc_hd__nand2_2 _4251_ (.A(\u_rx.cnt[9] ),
    .B(_0800_),
    .Y(_2123_));
 sky130_fd_sc_hd__nand2_2 _4252_ (.A(_0801_),
    .B(_2123_),
    .Y(_2124_));
 sky130_fd_sc_hd__a22o_2 _4253_ (.A1(net723),
    .A2(net17),
    .B1(_2112_),
    .B2(_2124_),
    .X(_0352_));
 sky130_fd_sc_hd__a21o_2 _4254_ (.A1(_0801_),
    .A2(_2105_),
    .B1(net17),
    .X(_2125_));
 sky130_fd_sc_hd__a22o_2 _4255_ (.A1(_0802_),
    .A2(_2112_),
    .B1(_2125_),
    .B2(net823),
    .X(_0353_));
 sky130_fd_sc_hd__o21ai_2 _4256_ (.A1(\u_rx.cnt[10] ),
    .A2(_0801_),
    .B1(\u_rx.cnt[11] ),
    .Y(_2126_));
 sky130_fd_sc_hd__nand2_2 _4257_ (.A(_0803_),
    .B(_2126_),
    .Y(_2127_));
 sky130_fd_sc_hd__a22o_2 _4258_ (.A1(net738),
    .A2(net17),
    .B1(_2112_),
    .B2(_2127_),
    .X(_0354_));
 sky130_fd_sc_hd__a21o_2 _4259_ (.A1(_0808_),
    .A2(_2105_),
    .B1(net17),
    .X(_2128_));
 sky130_fd_sc_hd__nor3_2 _4260_ (.A(\u_rx.cnt[12] ),
    .B(_0803_),
    .C(net17),
    .Y(_2129_));
 sky130_fd_sc_hd__o21a_2 _4261_ (.A1(_0803_),
    .A2(net17),
    .B1(\u_rx.cnt[12] ),
    .X(_2130_));
 sky130_fd_sc_hd__o21a_2 _4262_ (.A1(_2129_),
    .A2(_2130_),
    .B1(_2128_),
    .X(_0355_));
 sky130_fd_sc_hd__a21boi_2 _4263_ (.A1(net747),
    .A2(_2129_),
    .B1_N(_2128_),
    .Y(_2131_));
 sky130_fd_sc_hd__o21a_2 _4264_ (.A1(net747),
    .A2(_2129_),
    .B1(_2131_),
    .X(_0356_));
 sky130_fd_sc_hd__a21o_2 _4265_ (.A1(_0804_),
    .A2(_2105_),
    .B1(net17),
    .X(_2132_));
 sky130_fd_sc_hd__a22o_2 _4266_ (.A1(_0805_),
    .A2(_2112_),
    .B1(_2132_),
    .B2(net616),
    .X(_0357_));
 sky130_fd_sc_hd__and2_2 _4267_ (.A(_0806_),
    .B(_2105_),
    .X(_2133_));
 sky130_fd_sc_hd__o21a_2 _4268_ (.A1(net17),
    .A2(_2133_),
    .B1(net572),
    .X(_0358_));
 sky130_fd_sc_hd__o22a_2 _4269_ (.A1(\u_rx.state[2] ),
    .A2(_0847_),
    .B1(_0850_),
    .B2(\u_rx.rx_sync ),
    .X(_2134_));
 sky130_fd_sc_hd__and3b_2 _4270_ (.A_N(_2134_),
    .B(\u_rx.state[1] ),
    .C(_0846_),
    .X(_2135_));
 sky130_fd_sc_hd__or2_2 _4271_ (.A(_0848_),
    .B(_2134_),
    .X(_2136_));
 sky130_fd_sc_hd__mux2_1 _4272_ (.A0(_2135_),
    .A1(_2136_),
    .S(net945),
    .X(_0359_));
 sky130_fd_sc_hd__or2_2 _4273_ (.A(\u_rx.bitidx[1] ),
    .B(\u_rx.bitidx[0] ),
    .X(_2137_));
 sky130_fd_sc_hd__a32o_2 _4274_ (.A1(_0844_),
    .A2(_2135_),
    .A3(_2137_),
    .B1(_2136_),
    .B2(net831),
    .X(_0360_));
 sky130_fd_sc_hd__a21o_2 _4275_ (.A1(\u_rx.bitidx[1] ),
    .A2(\u_rx.bitidx[0] ),
    .B1(\u_rx.bitidx[2] ),
    .X(_2138_));
 sky130_fd_sc_hd__and2_2 _4276_ (.A(\u_rx.state[1] ),
    .B(_0845_),
    .X(_2139_));
 sky130_fd_sc_hd__and3_2 _4277_ (.A(_0845_),
    .B(_2135_),
    .C(_2138_),
    .X(_2140_));
 sky130_fd_sc_hd__a21o_2 _4278_ (.A1(net708),
    .A2(_2136_),
    .B1(_2140_),
    .X(_0361_));
 sky130_fd_sc_hd__o21a_2 _4279_ (.A1(_2134_),
    .A2(_2139_),
    .B1(net628),
    .X(_0362_));
 sky130_fd_sc_hd__o22a_2 _4280_ (.A1(net8),
    .A2(_0839_),
    .B1(_1707_),
    .B2(net729),
    .X(_0363_));
 sky130_fd_sc_hd__a21o_2 _4281_ (.A1(net656),
    .A2(_0841_),
    .B1(_0827_),
    .X(_0364_));
 sky130_fd_sc_hd__mux2_1 _4282_ (.A0(_0838_),
    .A1(net31),
    .S(net939),
    .X(_0365_));
 sky130_fd_sc_hd__nand2b_2 _4283_ (.A_N(\u_tx.cnt[0] ),
    .B(_0841_),
    .Y(_2141_));
 sky130_fd_sc_hd__a221o_2 _4284_ (.A1(_0829_),
    .A2(_0841_),
    .B1(_2141_),
    .B2(net881),
    .C1(_0827_),
    .X(_0366_));
 sky130_fd_sc_hd__o21ai_2 _4285_ (.A1(\u_tx.cnt[0] ),
    .A2(\u_tx.cnt[1] ),
    .B1(\u_tx.cnt[2] ),
    .Y(_2142_));
 sky130_fd_sc_hd__nand2_2 _4286_ (.A(_0830_),
    .B(_2142_),
    .Y(_2143_));
 sky130_fd_sc_hd__a22o_2 _4287_ (.A1(net731),
    .A2(net31),
    .B1(_2143_),
    .B2(_0838_),
    .X(_0367_));
 sky130_fd_sc_hd__nand2_2 _4288_ (.A(\u_tx.cnt[3] ),
    .B(_0830_),
    .Y(_2144_));
 sky130_fd_sc_hd__nand2_2 _4289_ (.A(_0831_),
    .B(_2144_),
    .Y(_2145_));
 sky130_fd_sc_hd__a22o_2 _4290_ (.A1(net727),
    .A2(net31),
    .B1(_2145_),
    .B2(_0838_),
    .X(_0368_));
 sky130_fd_sc_hd__or3b_2 _4291_ (.A(\u_tx.cnt[4] ),
    .B(_0831_),
    .C_N(_0841_),
    .X(_2146_));
 sky130_fd_sc_hd__nand2_2 _4292_ (.A(_0828_),
    .B(_2146_),
    .Y(_2147_));
 sky130_fd_sc_hd__o21a_2 _4293_ (.A1(_0831_),
    .A2(net31),
    .B1(\u_tx.cnt[4] ),
    .X(_2148_));
 sky130_fd_sc_hd__or2_2 _4294_ (.A(_2147_),
    .B(_2148_),
    .X(_0369_));
 sky130_fd_sc_hd__mux2_1 _4295_ (.A0(_2147_),
    .A1(_2146_),
    .S(net804),
    .X(_0370_));
 sky130_fd_sc_hd__o31ai_2 _4296_ (.A1(\u_tx.cnt[4] ),
    .A2(\u_tx.cnt[5] ),
    .A3(_0831_),
    .B1(\u_tx.cnt[6] ),
    .Y(_2149_));
 sky130_fd_sc_hd__nand2_2 _4297_ (.A(_0832_),
    .B(_2149_),
    .Y(_2150_));
 sky130_fd_sc_hd__a22o_2 _4298_ (.A1(net756),
    .A2(net31),
    .B1(_2150_),
    .B2(_0838_),
    .X(_0371_));
 sky130_fd_sc_hd__o21a_2 _4299_ (.A1(_0832_),
    .A2(net31),
    .B1(\u_tx.cnt[7] ),
    .X(_2151_));
 sky130_fd_sc_hd__or3b_2 _4300_ (.A(\u_tx.cnt[7] ),
    .B(_0832_),
    .C_N(_0841_),
    .X(_2152_));
 sky130_fd_sc_hd__nand2_2 _4301_ (.A(_0828_),
    .B(_2152_),
    .Y(_2153_));
 sky130_fd_sc_hd__or2_2 _4302_ (.A(_2151_),
    .B(_2153_),
    .X(_0372_));
 sky130_fd_sc_hd__mux2_1 _4303_ (.A0(_2153_),
    .A1(_2152_),
    .S(net803),
    .X(_0373_));
 sky130_fd_sc_hd__o31ai_2 _4304_ (.A1(\u_tx.cnt[7] ),
    .A2(\u_tx.cnt[8] ),
    .A3(_0832_),
    .B1(\u_tx.cnt[9] ),
    .Y(_2154_));
 sky130_fd_sc_hd__nand2_2 _4305_ (.A(_0833_),
    .B(_2154_),
    .Y(_2155_));
 sky130_fd_sc_hd__a22o_2 _4306_ (.A1(net755),
    .A2(_0842_),
    .B1(_2155_),
    .B2(_0838_),
    .X(_0374_));
 sky130_fd_sc_hd__xnor2_2 _4307_ (.A(\u_tx.cnt[10] ),
    .B(_0833_),
    .Y(_2156_));
 sky130_fd_sc_hd__a22o_2 _4308_ (.A1(net944),
    .A2(_0842_),
    .B1(_2156_),
    .B2(_0838_),
    .X(_0375_));
 sky130_fd_sc_hd__o21ai_2 _4309_ (.A1(\u_tx.cnt[10] ),
    .A2(_0833_),
    .B1(\u_tx.cnt[11] ),
    .Y(_2157_));
 sky130_fd_sc_hd__nand2_2 _4310_ (.A(_0834_),
    .B(_2157_),
    .Y(_2158_));
 sky130_fd_sc_hd__a22o_2 _4311_ (.A1(net733),
    .A2(_0842_),
    .B1(_2158_),
    .B2(_0838_),
    .X(_0376_));
 sky130_fd_sc_hd__nand2_2 _4312_ (.A(\u_tx.cnt[12] ),
    .B(_0834_),
    .Y(_2159_));
 sky130_fd_sc_hd__a21oi_2 _4313_ (.A1(_0835_),
    .A2(_2159_),
    .B1(_0839_),
    .Y(_2160_));
 sky130_fd_sc_hd__a21o_2 _4314_ (.A1(net697),
    .A2(net31),
    .B1(_2160_),
    .X(_0377_));
 sky130_fd_sc_hd__nand2_2 _4315_ (.A(\u_tx.cnt[13] ),
    .B(_0835_),
    .Y(_2161_));
 sky130_fd_sc_hd__a21oi_2 _4316_ (.A1(_0836_),
    .A2(_2161_),
    .B1(_0839_),
    .Y(_2162_));
 sky130_fd_sc_hd__a21o_2 _4317_ (.A1(net691),
    .A2(net31),
    .B1(_2162_),
    .X(_0378_));
 sky130_fd_sc_hd__a21o_2 _4318_ (.A1(\u_tx.state[0] ),
    .A2(_0836_),
    .B1(net31),
    .X(_2163_));
 sky130_fd_sc_hd__a2bb2o_2 _4319_ (.A1_N(_0837_),
    .A2_N(_0839_),
    .B1(_2163_),
    .B2(net680),
    .X(_0379_));
 sky130_fd_sc_hd__o211a_2 _4320_ (.A1(_0766_),
    .A2(_0837_),
    .B1(_0828_),
    .C1(net772),
    .X(_0380_));
 sky130_fd_sc_hd__and2_2 _4321_ (.A(_0840_),
    .B(_1706_),
    .X(_2164_));
 sky130_fd_sc_hd__nor2_2 _4322_ (.A(_0827_),
    .B(_2164_),
    .Y(_2165_));
 sky130_fd_sc_hd__mux2_1 _4323_ (.A0(net32),
    .A1(_2165_),
    .S(\u_tx.bitidx[0] ),
    .X(_0381_));
 sky130_fd_sc_hd__nand2_2 _4324_ (.A(\u_tx.bitidx[0] ),
    .B(\u_tx.bitidx[1] ),
    .Y(_2166_));
 sky130_fd_sc_hd__a21o_2 _4325_ (.A1(_2164_),
    .A2(_2166_),
    .B1(_2165_),
    .X(_2167_));
 sky130_fd_sc_hd__a31o_2 _4326_ (.A1(\u_tx.bitidx[0] ),
    .A2(_0840_),
    .A3(_1706_),
    .B1(\u_tx.bitidx[1] ),
    .X(_2168_));
 sky130_fd_sc_hd__and2_2 _4327_ (.A(_2167_),
    .B(_2168_),
    .X(_0382_));
 sky130_fd_sc_hd__and3_2 _4328_ (.A(\u_tx.bitidx[0] ),
    .B(\u_tx.bitidx[1] ),
    .C(_1706_),
    .X(_2169_));
 sky130_fd_sc_hd__mux2_1 _4329_ (.A0(_2169_),
    .A1(_2167_),
    .S(net863),
    .X(_0383_));
 sky130_fd_sc_hd__nand4_2 _4330_ (.A(\u_tx.bitidx[0] ),
    .B(\u_tx.bitidx[1] ),
    .C(\u_tx.bitidx[2] ),
    .D(\u_tx.bitidx[3] ),
    .Y(_2170_));
 sky130_fd_sc_hd__a31o_2 _4331_ (.A1(\u_tx.bitidx[0] ),
    .A2(\u_tx.bitidx[1] ),
    .A3(\u_tx.bitidx[2] ),
    .B1(\u_tx.bitidx[3] ),
    .X(_2171_));
 sky130_fd_sc_hd__a32o_2 _4332_ (.A1(_2164_),
    .A2(_2170_),
    .A3(_2171_),
    .B1(_2165_),
    .B2(net759),
    .X(_0384_));
 sky130_fd_sc_hd__a22o_2 _4333_ (.A1(\ema_y[0] ),
    .A2(net80),
    .B1(net74),
    .B2(net554),
    .X(_0385_));
 sky130_fd_sc_hd__a21o_2 _4334_ (.A1(net435),
    .A2(net74),
    .B1(_1154_),
    .X(_0386_));
 sky130_fd_sc_hd__a21o_2 _4335_ (.A1(net443),
    .A2(net75),
    .B1(_1159_),
    .X(_0387_));
 sky130_fd_sc_hd__a21o_2 _4336_ (.A1(net445),
    .A2(net75),
    .B1(_1161_),
    .X(_0388_));
 sky130_fd_sc_hd__a21o_2 _4337_ (.A1(net431),
    .A2(net75),
    .B1(_1164_),
    .X(_0389_));
 sky130_fd_sc_hd__a21o_2 _4338_ (.A1(net430),
    .A2(net75),
    .B1(_1166_),
    .X(_0390_));
 sky130_fd_sc_hd__a21o_2 _4339_ (.A1(net696),
    .A2(net75),
    .B1(_1168_),
    .X(_0391_));
 sky130_fd_sc_hd__a21o_2 _4340_ (.A1(net671),
    .A2(net75),
    .B1(_1171_),
    .X(_0392_));
 sky130_fd_sc_hd__a21o_2 _4341_ (.A1(net444),
    .A2(net74),
    .B1(_1174_),
    .X(_0393_));
 sky130_fd_sc_hd__a21o_2 _4342_ (.A1(net681),
    .A2(net74),
    .B1(_1176_),
    .X(_0394_));
 sky130_fd_sc_hd__a21o_2 _4343_ (.A1(net660),
    .A2(net74),
    .B1(_1179_),
    .X(_0395_));
 sky130_fd_sc_hd__a21o_2 _4344_ (.A1(net473),
    .A2(net74),
    .B1(_1182_),
    .X(_0396_));
 sky130_fd_sc_hd__a21o_2 _4345_ (.A1(net446),
    .A2(net74),
    .B1(_1184_),
    .X(_0397_));
 sky130_fd_sc_hd__a21o_2 _4346_ (.A1(net587),
    .A2(net74),
    .B1(_1186_),
    .X(_0398_));
 sky130_fd_sc_hd__a21o_2 _4347_ (.A1(net438),
    .A2(net74),
    .B1(_1189_),
    .X(_0399_));
 sky130_fd_sc_hd__a22o_2 _4348_ (.A1(net206),
    .A2(net80),
    .B1(net74),
    .B2(net617),
    .X(_0400_));
 sky130_fd_sc_hd__a21bo_2 _4349_ (.A1(net543),
    .A2(net69),
    .B1_N(_1220_),
    .X(_0401_));
 sky130_fd_sc_hd__a21bo_2 _4350_ (.A1(net553),
    .A2(net72),
    .B1_N(_1223_),
    .X(_0402_));
 sky130_fd_sc_hd__a21bo_2 _4351_ (.A1(net666),
    .A2(net72),
    .B1_N(_1226_),
    .X(_0403_));
 sky130_fd_sc_hd__a21bo_2 _4352_ (.A1(net714),
    .A2(net72),
    .B1_N(_1229_),
    .X(_0404_));
 sky130_fd_sc_hd__a21bo_2 _4353_ (.A1(net663),
    .A2(net72),
    .B1_N(_1231_),
    .X(_0405_));
 sky130_fd_sc_hd__a21bo_2 _4354_ (.A1(net796),
    .A2(net69),
    .B1_N(_1233_),
    .X(_0406_));
 sky130_fd_sc_hd__a21bo_2 _4355_ (.A1(net749),
    .A2(net70),
    .B1_N(_1235_),
    .X(_0407_));
 sky130_fd_sc_hd__a21bo_2 _4356_ (.A1(net757),
    .A2(net69),
    .B1_N(_1237_),
    .X(_0408_));
 sky130_fd_sc_hd__a21bo_2 _4357_ (.A1(net639),
    .A2(net68),
    .B1_N(_1239_),
    .X(_0409_));
 sky130_fd_sc_hd__a21bo_2 _4358_ (.A1(net794),
    .A2(net68),
    .B1_N(_1241_),
    .X(_0410_));
 sky130_fd_sc_hd__a21bo_2 _4359_ (.A1(net760),
    .A2(net73),
    .B1_N(_1243_),
    .X(_0411_));
 sky130_fd_sc_hd__a21bo_2 _4360_ (.A1(net594),
    .A2(net65),
    .B1_N(_1245_),
    .X(_0412_));
 sky130_fd_sc_hd__a21bo_2 _4361_ (.A1(net817),
    .A2(net67),
    .B1_N(_1248_),
    .X(_0413_));
 sky130_fd_sc_hd__a21bo_2 _4362_ (.A1(net789),
    .A2(net65),
    .B1_N(_1250_),
    .X(_0414_));
 sky130_fd_sc_hd__a21bo_2 _4363_ (.A1(net785),
    .A2(net65),
    .B1_N(_1252_),
    .X(_0415_));
 sky130_fd_sc_hd__a22o_2 _4364_ (.A1(net206),
    .A2(net80),
    .B1(net65),
    .B2(\r_temp_min[15] ),
    .X(_2172_));
 sky130_fd_sc_hd__a31o_2 _4365_ (.A1(have_stats),
    .A2(net897),
    .A3(net80),
    .B1(_2172_),
    .X(_0416_));
 sky130_fd_sc_hd__mux2_1 _4366_ (.A0(_0747_),
    .A1(_0769_),
    .S(_1144_),
    .X(_2173_));
 sky130_fd_sc_hd__nand2_2 _4367_ (.A(have_stats),
    .B(_2173_),
    .Y(_2174_));
 sky130_fd_sc_hd__a22o_2 _4368_ (.A1(net744),
    .A2(net69),
    .B1(_1219_),
    .B2(_2174_),
    .X(_0417_));
 sky130_fd_sc_hd__a21o_2 _4369_ (.A1(net436),
    .A2(net71),
    .B1(_1156_),
    .X(_0418_));
 sky130_fd_sc_hd__a21o_2 _4370_ (.A1(net483),
    .A2(net71),
    .B1(_1160_),
    .X(_0419_));
 sky130_fd_sc_hd__a21o_2 _4371_ (.A1(net705),
    .A2(net71),
    .B1(_1162_),
    .X(_0420_));
 sky130_fd_sc_hd__a21o_2 _4372_ (.A1(net440),
    .A2(net71),
    .B1(_1165_),
    .X(_0421_));
 sky130_fd_sc_hd__a21o_2 _4373_ (.A1(net441),
    .A2(net70),
    .B1(_1167_),
    .X(_0422_));
 sky130_fd_sc_hd__a21o_2 _4374_ (.A1(net668),
    .A2(net70),
    .B1(_1169_),
    .X(_0423_));
 sky130_fd_sc_hd__a21o_2 _4375_ (.A1(net672),
    .A2(net70),
    .B1(_1172_),
    .X(_0424_));
 sky130_fd_sc_hd__a21o_2 _4376_ (.A1(net450),
    .A2(net73),
    .B1(_1175_),
    .X(_0425_));
 sky130_fd_sc_hd__a21o_2 _4377_ (.A1(net706),
    .A2(net68),
    .B1(_1177_),
    .X(_0426_));
 sky130_fd_sc_hd__a21o_2 _4378_ (.A1(net449),
    .A2(net68),
    .B1(_1180_),
    .X(_0427_));
 sky130_fd_sc_hd__a21o_2 _4379_ (.A1(net455),
    .A2(net67),
    .B1(_1183_),
    .X(_0428_));
 sky130_fd_sc_hd__a21o_2 _4380_ (.A1(net437),
    .A2(net66),
    .B1(_1185_),
    .X(_0429_));
 sky130_fd_sc_hd__a21o_2 _4381_ (.A1(net464),
    .A2(net66),
    .B1(_1187_),
    .X(_0430_));
 sky130_fd_sc_hd__a21o_2 _4382_ (.A1(net458),
    .A2(net67),
    .B1(_1190_),
    .X(_0431_));
 sky130_fd_sc_hd__a32o_2 _4383_ (.A1(net206),
    .A2(_0909_),
    .A3(_1192_),
    .B1(net66),
    .B2(net451),
    .X(_0432_));
 sky130_fd_sc_hd__o21a_2 _4384_ (.A1(net362),
    .A2(net655),
    .B1(net108),
    .X(_0433_));
 sky130_fd_sc_hd__a22o_2 _4385_ (.A1(net456),
    .A2(net80),
    .B1(net75),
    .B2(f_filter_init),
    .X(_0434_));
 sky130_fd_sc_hd__and4_2 _4386_ (.A(net244),
    .B(\r_ctrl[0] ),
    .C(_1105_),
    .D(_1107_),
    .X(_2175_));
 sky130_fd_sc_hd__mux2_1 _4387_ (.A0(net372),
    .A1(\r_i2c_cfg[0] ),
    .S(net11),
    .X(_0435_));
 sky130_fd_sc_hd__mux2_1 _4388_ (.A0(net390),
    .A1(\r_i2c_cfg[1] ),
    .S(net11),
    .X(_0436_));
 sky130_fd_sc_hd__mux2_1 _4389_ (.A0(net374),
    .A1(\r_i2c_cfg[2] ),
    .S(net11),
    .X(_0437_));
 sky130_fd_sc_hd__mux2_1 _4390_ (.A0(net380),
    .A1(\r_i2c_cfg[3] ),
    .S(net11),
    .X(_0438_));
 sky130_fd_sc_hd__mux2_1 _4391_ (.A0(net381),
    .A1(\r_i2c_cfg[4] ),
    .S(net11),
    .X(_0439_));
 sky130_fd_sc_hd__mux2_1 _4392_ (.A0(net369),
    .A1(\r_i2c_cfg[5] ),
    .S(net11),
    .X(_0440_));
 sky130_fd_sc_hd__mux2_1 _4393_ (.A0(net385),
    .A1(\r_i2c_cfg[6] ),
    .S(net11),
    .X(_0441_));
 sky130_fd_sc_hd__mux2_1 _4394_ (.A0(net397),
    .A1(\r_i2c_cfg[16] ),
    .S(net9),
    .X(_0442_));
 sky130_fd_sc_hd__mux2_1 _4395_ (.A0(net403),
    .A1(\r_i2c_cfg[17] ),
    .S(net9),
    .X(_0443_));
 sky130_fd_sc_hd__mux2_1 _4396_ (.A0(net410),
    .A1(\r_i2c_cfg[18] ),
    .S(net10),
    .X(_0444_));
 sky130_fd_sc_hd__mux2_1 _4397_ (.A0(net401),
    .A1(\r_i2c_cfg[19] ),
    .S(net10),
    .X(_0445_));
 sky130_fd_sc_hd__mux2_1 _4398_ (.A0(net404),
    .A1(\r_i2c_cfg[20] ),
    .S(net10),
    .X(_0446_));
 sky130_fd_sc_hd__mux2_1 _4399_ (.A0(net407),
    .A1(\r_i2c_cfg[21] ),
    .S(net10),
    .X(_0447_));
 sky130_fd_sc_hd__mux2_1 _4400_ (.A0(net392),
    .A1(\r_i2c_cfg[22] ),
    .S(net10),
    .X(_0448_));
 sky130_fd_sc_hd__mux2_1 _4401_ (.A0(net395),
    .A1(\r_i2c_cfg[23] ),
    .S(net11),
    .X(_0449_));
 sky130_fd_sc_hd__mux2_1 _4402_ (.A0(net399),
    .A1(\r_i2c_cfg[24] ),
    .S(net9),
    .X(_0450_));
 sky130_fd_sc_hd__mux2_1 _4403_ (.A0(net433),
    .A1(\r_i2c_cfg[25] ),
    .S(net9),
    .X(_0451_));
 sky130_fd_sc_hd__mux2_1 _4404_ (.A0(net454),
    .A1(\r_i2c_cfg[26] ),
    .S(net9),
    .X(_0452_));
 sky130_fd_sc_hd__mux2_1 _4405_ (.A0(\i2c_timeout[3] ),
    .A1(net416),
    .S(net9),
    .X(_0453_));
 sky130_fd_sc_hd__mux2_1 _4406_ (.A0(net424),
    .A1(\r_i2c_cfg[28] ),
    .S(net9),
    .X(_0454_));
 sky130_fd_sc_hd__mux2_1 _4407_ (.A0(net439),
    .A1(\r_i2c_cfg[29] ),
    .S(net9),
    .X(_0455_));
 sky130_fd_sc_hd__mux2_1 _4408_ (.A0(net463),
    .A1(\r_i2c_cfg[30] ),
    .S(net9),
    .X(_0456_));
 sky130_fd_sc_hd__mux2_1 _4409_ (.A0(net634),
    .A1(\r_i2c_cfg[31] ),
    .S(net9),
    .X(_0457_));
 sky130_fd_sc_hd__and2b_2 _4410_ (.A_N(_1097_),
    .B(_1104_),
    .X(_2176_));
 sky130_fd_sc_hd__mux2_1 _4411_ (.A0(net15),
    .A1(net40),
    .S(net962),
    .X(_0458_));
 sky130_fd_sc_hd__a32o_2 _4412_ (.A1(_0911_),
    .A2(_1047_),
    .A3(net15),
    .B1(net40),
    .B2(net853),
    .X(_0459_));
 sky130_fd_sc_hd__a22o_2 _4413_ (.A1(net894),
    .A2(net38),
    .B1(net15),
    .B2(_1050_),
    .X(_0460_));
 sky130_fd_sc_hd__a22o_2 _4414_ (.A1(net701),
    .A2(net38),
    .B1(net15),
    .B2(_1054_),
    .X(_0461_));
 sky130_fd_sc_hd__a22o_2 _4415_ (.A1(net957),
    .A2(net38),
    .B1(net15),
    .B2(_1032_),
    .X(_0462_));
 sky130_fd_sc_hd__a22o_2 _4416_ (.A1(net782),
    .A2(net39),
    .B1(net15),
    .B2(_1029_),
    .X(_0463_));
 sky130_fd_sc_hd__a22o_2 _4417_ (.A1(net875),
    .A2(net39),
    .B1(net15),
    .B2(_1026_),
    .X(_0464_));
 sky130_fd_sc_hd__a22o_2 _4418_ (.A1(net687),
    .A2(net39),
    .B1(net16),
    .B2(_1061_),
    .X(_0465_));
 sky130_fd_sc_hd__a22o_2 _4419_ (.A1(\ms_cnt[8] ),
    .A2(net39),
    .B1(net16),
    .B2(_1064_),
    .X(_0466_));
 sky130_fd_sc_hd__a22o_2 _4420_ (.A1(net783),
    .A2(net39),
    .B1(net14),
    .B2(_1067_),
    .X(_0467_));
 sky130_fd_sc_hd__a22o_2 _4421_ (.A1(net882),
    .A2(net39),
    .B1(net16),
    .B2(_1024_),
    .X(_0468_));
 sky130_fd_sc_hd__a32o_2 _4422_ (.A1(_0917_),
    .A2(_1020_),
    .A3(net14),
    .B1(net38),
    .B2(net650),
    .X(_0469_));
 sky130_fd_sc_hd__a22o_2 _4423_ (.A1(net947),
    .A2(net38),
    .B1(net14),
    .B2(_1017_),
    .X(_0470_));
 sky130_fd_sc_hd__a22o_2 _4424_ (.A1(net732),
    .A2(net38),
    .B1(net14),
    .B2(_1015_),
    .X(_0471_));
 sky130_fd_sc_hd__a22o_2 _4425_ (.A1(net918),
    .A2(net38),
    .B1(net14),
    .B2(_1011_),
    .X(_0472_));
 sky130_fd_sc_hd__a22o_2 _4426_ (.A1(net737),
    .A2(net38),
    .B1(net14),
    .B2(_1008_),
    .X(_0473_));
 sky130_fd_sc_hd__a22o_2 _4427_ (.A1(net734),
    .A2(net38),
    .B1(net14),
    .B2(_1000_),
    .X(_0474_));
 sky130_fd_sc_hd__a22o_2 _4428_ (.A1(net825),
    .A2(net38),
    .B1(net14),
    .B2(_0997_),
    .X(_0475_));
 sky130_fd_sc_hd__a22o_2 _4429_ (.A1(net889),
    .A2(net40),
    .B1(net14),
    .B2(_0991_),
    .X(_0476_));
 sky130_fd_sc_hd__a22o_2 _4430_ (.A1(net679),
    .A2(net40),
    .B1(net14),
    .B2(_0987_),
    .X(_0477_));
 sky130_fd_sc_hd__a22o_2 _4431_ (.A1(net926),
    .A2(net40),
    .B1(net15),
    .B2(_0982_),
    .X(_0478_));
 sky130_fd_sc_hd__a22o_2 _4432_ (.A1(net740),
    .A2(net40),
    .B1(net15),
    .B2(_0979_),
    .X(_0479_));
 sky130_fd_sc_hd__a22o_2 _4433_ (.A1(\ms_cnt[22] ),
    .A2(net40),
    .B1(net16),
    .B2(_0975_),
    .X(_0480_));
 sky130_fd_sc_hd__a32o_2 _4434_ (.A1(_0926_),
    .A2(_0972_),
    .A3(net16),
    .B1(net40),
    .B2(net754),
    .X(_0481_));
 sky130_fd_sc_hd__a22o_2 _4435_ (.A1(net960),
    .A2(net40),
    .B1(net16),
    .B2(_0968_),
    .X(_0482_));
 sky130_fd_sc_hd__a22o_2 _4436_ (.A1(net790),
    .A2(net40),
    .B1(net16),
    .B2(_0965_),
    .X(_0483_));
 sky130_fd_sc_hd__a22o_2 _4437_ (.A1(net886),
    .A2(net41),
    .B1(net16),
    .B2(_0954_),
    .X(_0484_));
 sky130_fd_sc_hd__a32o_2 _4438_ (.A1(_0928_),
    .A2(_0956_),
    .A3(net16),
    .B1(net41),
    .B2(net653),
    .X(_0485_));
 sky130_fd_sc_hd__a22o_2 _4439_ (.A1(net893),
    .A2(net41),
    .B1(_2176_),
    .B2(_0943_),
    .X(_0486_));
 sky130_fd_sc_hd__a22o_2 _4440_ (.A1(net690),
    .A2(net41),
    .B1(_2176_),
    .B2(_0941_),
    .X(_0487_));
 sky130_fd_sc_hd__a22o_2 _4441_ (.A1(net784),
    .A2(net41),
    .B1(_2176_),
    .B2(_0937_),
    .X(_0488_));
 sky130_fd_sc_hd__a22o_2 _4442_ (.A1(net739),
    .A2(net41),
    .B1(_2176_),
    .B2(_0933_),
    .X(_0489_));
 sky130_fd_sc_hd__and3_2 _4443_ (.A(net185),
    .B(_0813_),
    .C(_1726_),
    .X(_2177_));
 sky130_fd_sc_hd__nand3_2 _4444_ (.A(net185),
    .B(_0813_),
    .C(_1726_),
    .Y(_2178_));
 sky130_fd_sc_hd__nor2_2 _4445_ (.A(net111),
    .B(net160),
    .Y(_2179_));
 sky130_fd_sc_hd__nand2_2 _4446_ (.A(net105),
    .B(_2178_),
    .Y(_2180_));
 sky130_fd_sc_hd__a22o_2 _4447_ (.A1(\wr_data[0] ),
    .A2(net159),
    .B1(net57),
    .B2(net900),
    .X(_0490_));
 sky130_fd_sc_hd__a22o_2 _4448_ (.A1(_1724_),
    .A2(net159),
    .B1(net57),
    .B2(net949),
    .X(_0491_));
 sky130_fd_sc_hd__a22o_2 _4449_ (.A1(\wr_data[2] ),
    .A2(net159),
    .B1(net57),
    .B2(net946),
    .X(_0492_));
 sky130_fd_sc_hd__o22a_2 _4450_ (.A1(\wr_data[3] ),
    .A2(_2178_),
    .B1(_2180_),
    .B2(net943),
    .X(_0493_));
 sky130_fd_sc_hd__a22o_2 _4451_ (.A1(\wr_data[4] ),
    .A2(net160),
    .B1(net58),
    .B2(\r_sample_period[4] ),
    .X(_0494_));
 sky130_fd_sc_hd__o22a_2 _4452_ (.A1(\wr_data[5] ),
    .A2(_2178_),
    .B1(_2180_),
    .B2(\r_sample_period[5] ),
    .X(_0495_));
 sky130_fd_sc_hd__o22a_2 _4453_ (.A1(\wr_data[6] ),
    .A2(_2178_),
    .B1(_2180_),
    .B2(\r_sample_period[6] ),
    .X(_0496_));
 sky130_fd_sc_hd__o22a_2 _4454_ (.A1(\wr_data[7] ),
    .A2(_2178_),
    .B1(_2180_),
    .B2(\r_sample_period[7] ),
    .X(_0497_));
 sky130_fd_sc_hd__o22a_2 _4455_ (.A1(\wr_data[8] ),
    .A2(_2178_),
    .B1(_2180_),
    .B2(net969),
    .X(_0498_));
 sky130_fd_sc_hd__o22a_2 _4456_ (.A1(net973),
    .A2(_2178_),
    .B1(_2180_),
    .B2(\r_sample_period[9] ),
    .X(_0499_));
 sky130_fd_sc_hd__a22o_2 _4457_ (.A1(net818),
    .A2(net160),
    .B1(net58),
    .B2(\r_sample_period[10] ),
    .X(_0500_));
 sky130_fd_sc_hd__a22o_2 _4458_ (.A1(net843),
    .A2(net160),
    .B1(net58),
    .B2(\r_sample_period[11] ),
    .X(_0501_));
 sky130_fd_sc_hd__a22o_2 _4459_ (.A1(net829),
    .A2(net160),
    .B1(net58),
    .B2(\r_sample_period[12] ),
    .X(_0502_));
 sky130_fd_sc_hd__a22o_2 _4460_ (.A1(net816),
    .A2(net160),
    .B1(net58),
    .B2(\r_sample_period[13] ),
    .X(_0503_));
 sky130_fd_sc_hd__a22o_2 _4461_ (.A1(net867),
    .A2(net160),
    .B1(net58),
    .B2(\r_sample_period[14] ),
    .X(_0504_));
 sky130_fd_sc_hd__a22o_2 _4462_ (.A1(net899),
    .A2(net160),
    .B1(net58),
    .B2(net923),
    .X(_0505_));
 sky130_fd_sc_hd__a22o_2 _4463_ (.A1(net533),
    .A2(net157),
    .B1(net55),
    .B2(\r_sample_period[16] ),
    .X(_0506_));
 sky130_fd_sc_hd__a22o_2 _4464_ (.A1(net612),
    .A2(net157),
    .B1(net55),
    .B2(net892),
    .X(_0507_));
 sky130_fd_sc_hd__a22o_2 _4465_ (.A1(net550),
    .A2(net157),
    .B1(net55),
    .B2(net724),
    .X(_0508_));
 sky130_fd_sc_hd__a22o_2 _4466_ (.A1(net496),
    .A2(net160),
    .B1(net58),
    .B2(\r_sample_period[19] ),
    .X(_0509_));
 sky130_fd_sc_hd__a22o_2 _4467_ (.A1(net778),
    .A2(net157),
    .B1(net55),
    .B2(\r_sample_period[20] ),
    .X(_0510_));
 sky130_fd_sc_hd__a22o_2 _4468_ (.A1(net770),
    .A2(net157),
    .B1(net55),
    .B2(net777),
    .X(_0511_));
 sky130_fd_sc_hd__a22o_2 _4469_ (.A1(net821),
    .A2(net157),
    .B1(net55),
    .B2(\r_sample_period[22] ),
    .X(_0512_));
 sky130_fd_sc_hd__a22o_2 _4470_ (.A1(net906),
    .A2(net157),
    .B1(net55),
    .B2(\r_sample_period[23] ),
    .X(_0513_));
 sky130_fd_sc_hd__a22o_2 _4471_ (.A1(net693),
    .A2(net157),
    .B1(net55),
    .B2(net951),
    .X(_0514_));
 sky130_fd_sc_hd__a22o_2 _4472_ (.A1(net872),
    .A2(net157),
    .B1(net55),
    .B2(\r_sample_period[25] ),
    .X(_0515_));
 sky130_fd_sc_hd__a22o_2 _4473_ (.A1(net801),
    .A2(net157),
    .B1(net55),
    .B2(net861),
    .X(_0516_));
 sky130_fd_sc_hd__a22o_2 _4474_ (.A1(net699),
    .A2(net158),
    .B1(net56),
    .B2(net930),
    .X(_0517_));
 sky130_fd_sc_hd__a22o_2 _4475_ (.A1(\wr_data[28] ),
    .A2(net158),
    .B1(net56),
    .B2(net955),
    .X(_0518_));
 sky130_fd_sc_hd__a22o_2 _4476_ (.A1(net855),
    .A2(net158),
    .B1(net56),
    .B2(\r_sample_period[29] ),
    .X(_0519_));
 sky130_fd_sc_hd__a22o_2 _4477_ (.A1(net916),
    .A2(net158),
    .B1(net56),
    .B2(net932),
    .X(_0520_));
 sky130_fd_sc_hd__nor2_2 _4478_ (.A(_0787_),
    .B(net110),
    .Y(_2181_));
 sky130_fd_sc_hd__a22o_2 _4479_ (.A1(\r_sample_period[31] ),
    .A2(net56),
    .B1(_2181_),
    .B2(net158),
    .X(_0521_));
 sky130_fd_sc_hd__and4_2 _4480_ (.A(\wr_addr[5] ),
    .B(\wr_addr[4] ),
    .C(_0812_),
    .D(_1726_),
    .X(_2182_));
 sky130_fd_sc_hd__inv_2 _4481_ (.A(_2182_),
    .Y(_2183_));
 sky130_fd_sc_hd__nor2_2 _4482_ (.A(net112),
    .B(_2182_),
    .Y(_2184_));
 sky130_fd_sc_hd__nand2_2 _4483_ (.A(net106),
    .B(_2183_),
    .Y(_2185_));
 sky130_fd_sc_hd__and4_2 _4484_ (.A(\wr_data[27] ),
    .B(\wr_data[24] ),
    .C(\wr_data[25] ),
    .D(\wr_data[22] ),
    .X(_2186_));
 sky130_fd_sc_hd__and4_2 _4485_ (.A(\wr_data[30] ),
    .B(\wr_data[28] ),
    .C(\wr_data[29] ),
    .D(\wr_data[26] ),
    .X(_2187_));
 sky130_fd_sc_hd__and4_2 _4486_ (.A(\wr_data[19] ),
    .B(\wr_data[16] ),
    .C(\wr_data[17] ),
    .D(\wr_data[15] ),
    .X(_2188_));
 sky130_fd_sc_hd__and4_2 _4487_ (.A(\wr_data[23] ),
    .B(\wr_data[20] ),
    .C(\wr_data[21] ),
    .D(\wr_data[18] ),
    .X(_2189_));
 sky130_fd_sc_hd__a41o_2 _4488_ (.A1(_2186_),
    .A2(_2187_),
    .A3(_2188_),
    .A4(_2189_),
    .B1(_0787_),
    .X(_2190_));
 sky130_fd_sc_hd__and2_2 _4489_ (.A(net106),
    .B(_2190_),
    .X(_2191_));
 sky130_fd_sc_hd__or4_2 _4490_ (.A(\wr_data[27] ),
    .B(\wr_data[24] ),
    .C(\wr_data[25] ),
    .D(\wr_data[22] ),
    .X(_2192_));
 sky130_fd_sc_hd__or4_2 _4491_ (.A(\wr_data[30] ),
    .B(\wr_data[28] ),
    .C(\wr_data[29] ),
    .D(\wr_data[26] ),
    .X(_2193_));
 sky130_fd_sc_hd__or4_2 _4492_ (.A(\wr_data[23] ),
    .B(\wr_data[20] ),
    .C(\wr_data[21] ),
    .D(\wr_data[18] ),
    .X(_2194_));
 sky130_fd_sc_hd__or4_2 _4493_ (.A(\wr_data[19] ),
    .B(\wr_data[16] ),
    .C(\wr_data[17] ),
    .D(\wr_data[15] ),
    .X(_2195_));
 sky130_fd_sc_hd__or4_2 _4494_ (.A(_2192_),
    .B(_2193_),
    .C(_2194_),
    .D(_2195_),
    .X(_2196_));
 sky130_fd_sc_hd__and4_2 _4495_ (.A(\wr_data[4] ),
    .B(\wr_data[3] ),
    .C(\wr_data[9] ),
    .D(\wr_data[6] ),
    .X(_2197_));
 sky130_fd_sc_hd__and4_2 _4496_ (.A(\wr_data[1] ),
    .B(\wr_data[8] ),
    .C(\wr_data[2] ),
    .D(\wr_data[5] ),
    .X(_2198_));
 sky130_fd_sc_hd__and4_2 _4497_ (.A(\wr_data[7] ),
    .B(\wr_data[0] ),
    .C(\wr_data[10] ),
    .D(\wr_data[11] ),
    .X(_2199_));
 sky130_fd_sc_hd__and3_2 _4498_ (.A(\wr_data[14] ),
    .B(\wr_data[12] ),
    .C(\wr_data[13] ),
    .X(_2200_));
 sky130_fd_sc_hd__and4_2 _4499_ (.A(_2197_),
    .B(_2198_),
    .C(_2199_),
    .D(_2200_),
    .X(_2201_));
 sky130_fd_sc_hd__o21a_2 _4500_ (.A1(_2196_),
    .A2(_2201_),
    .B1(_0787_),
    .X(_2202_));
 sky130_fd_sc_hd__o21a_2 _4501_ (.A1(\wr_data[0] ),
    .A2(net92),
    .B1(net53),
    .X(_2203_));
 sky130_fd_sc_hd__mux2_1 _4502_ (.A0(net847),
    .A1(_2203_),
    .S(net54),
    .X(_0522_));
 sky130_fd_sc_hd__o21a_2 _4503_ (.A1(\wr_data[1] ),
    .A2(net92),
    .B1(net53),
    .X(_2204_));
 sky130_fd_sc_hd__mux2_1 _4504_ (.A0(net913),
    .A1(_2204_),
    .S(net54),
    .X(_0523_));
 sky130_fd_sc_hd__o21a_2 _4505_ (.A1(\wr_data[2] ),
    .A2(net92),
    .B1(net53),
    .X(_2205_));
 sky130_fd_sc_hd__mux2_1 _4506_ (.A0(net937),
    .A1(_2205_),
    .S(net54),
    .X(_0524_));
 sky130_fd_sc_hd__o21a_2 _4507_ (.A1(\wr_data[3] ),
    .A2(net93),
    .B1(net53),
    .X(_2206_));
 sky130_fd_sc_hd__mux2_1 _4508_ (.A0(\r_alarm_low_warn[3] ),
    .A1(_2206_),
    .S(net54),
    .X(_0525_));
 sky130_fd_sc_hd__o21a_2 _4509_ (.A1(\wr_data[4] ),
    .A2(net93),
    .B1(net53),
    .X(_2207_));
 sky130_fd_sc_hd__mux2_1 _4510_ (.A0(\r_alarm_low_warn[4] ),
    .A1(_2207_),
    .S(_2185_),
    .X(_0526_));
 sky130_fd_sc_hd__o21a_2 _4511_ (.A1(\wr_data[5] ),
    .A2(net93),
    .B1(_2191_),
    .X(_2208_));
 sky130_fd_sc_hd__mux2_1 _4512_ (.A0(\r_alarm_low_warn[5] ),
    .A1(_2208_),
    .S(_2185_),
    .X(_0527_));
 sky130_fd_sc_hd__o21a_2 _4513_ (.A1(\wr_data[6] ),
    .A2(net93),
    .B1(_2191_),
    .X(_2209_));
 sky130_fd_sc_hd__mux2_1 _4514_ (.A0(net907),
    .A1(_2209_),
    .S(_2185_),
    .X(_0528_));
 sky130_fd_sc_hd__o21a_2 _4515_ (.A1(\wr_data[7] ),
    .A2(net93),
    .B1(_2191_),
    .X(_2210_));
 sky130_fd_sc_hd__mux2_1 _4516_ (.A0(net852),
    .A1(_2210_),
    .S(_2185_),
    .X(_0529_));
 sky130_fd_sc_hd__o21a_2 _4517_ (.A1(\wr_data[8] ),
    .A2(net92),
    .B1(net53),
    .X(_2211_));
 sky130_fd_sc_hd__mux2_1 _4518_ (.A0(net924),
    .A1(_2211_),
    .S(net54),
    .X(_0530_));
 sky130_fd_sc_hd__a21o_2 _4519_ (.A1(\wr_data[9] ),
    .A2(_2190_),
    .B1(net92),
    .X(_2212_));
 sky130_fd_sc_hd__o22a_2 _4520_ (.A1(\r_alarm_low_warn[9] ),
    .A2(net54),
    .B1(_2212_),
    .B2(_2183_),
    .X(_0531_));
 sky130_fd_sc_hd__o21a_2 _4521_ (.A1(\wr_data[10] ),
    .A2(net92),
    .B1(net53),
    .X(_2213_));
 sky130_fd_sc_hd__mux2_1 _4522_ (.A0(net929),
    .A1(_2213_),
    .S(net54),
    .X(_0532_));
 sky130_fd_sc_hd__a21o_2 _4523_ (.A1(\wr_data[11] ),
    .A2(_2190_),
    .B1(net92),
    .X(_2214_));
 sky130_fd_sc_hd__a22o_2 _4524_ (.A1(\r_alarm_low_warn[11] ),
    .A2(_2184_),
    .B1(_2214_),
    .B2(_2182_),
    .X(_0533_));
 sky130_fd_sc_hd__o21a_2 _4525_ (.A1(\wr_data[12] ),
    .A2(net92),
    .B1(net53),
    .X(_2215_));
 sky130_fd_sc_hd__mux2_1 _4526_ (.A0(\r_alarm_low_warn[12] ),
    .A1(_2215_),
    .S(net54),
    .X(_0534_));
 sky130_fd_sc_hd__o21a_2 _4527_ (.A1(\wr_data[13] ),
    .A2(net92),
    .B1(net53),
    .X(_2216_));
 sky130_fd_sc_hd__mux2_1 _4528_ (.A0(net950),
    .A1(_2216_),
    .S(net54),
    .X(_0535_));
 sky130_fd_sc_hd__o21a_2 _4529_ (.A1(\wr_data[14] ),
    .A2(net92),
    .B1(net53),
    .X(_2217_));
 sky130_fd_sc_hd__mux2_1 _4530_ (.A0(net970),
    .A1(_2217_),
    .S(net54),
    .X(_0536_));
 sky130_fd_sc_hd__a22o_2 _4531_ (.A1(\wr_data[31] ),
    .A2(_2182_),
    .B1(_2184_),
    .B2(net798),
    .X(_0537_));
 sky130_fd_sc_hd__and4_2 _4532_ (.A(wr_en),
    .B(_0813_),
    .C(_1719_),
    .D(_1725_),
    .X(_2218_));
 sky130_fd_sc_hd__inv_2 _4533_ (.A(_2218_),
    .Y(_2219_));
 sky130_fd_sc_hd__nand2_2 _4534_ (.A(_0817_),
    .B(_2219_),
    .Y(_2220_));
 sky130_fd_sc_hd__inv_2 _4535_ (.A(net51),
    .Y(_2221_));
 sky130_fd_sc_hd__mux2_1 _4536_ (.A0(net824),
    .A1(_2203_),
    .S(net51),
    .X(_0538_));
 sky130_fd_sc_hd__mux2_1 _4537_ (.A0(net871),
    .A1(_2204_),
    .S(net51),
    .X(_0539_));
 sky130_fd_sc_hd__mux2_1 _4538_ (.A0(net820),
    .A1(_2205_),
    .S(net51),
    .X(_0540_));
 sky130_fd_sc_hd__mux2_1 _4539_ (.A0(net860),
    .A1(_2206_),
    .S(net52),
    .X(_0541_));
 sky130_fd_sc_hd__mux2_1 _4540_ (.A0(\r_alarm_high_warn[4] ),
    .A1(_2207_),
    .S(net52),
    .X(_0542_));
 sky130_fd_sc_hd__mux2_1 _4541_ (.A0(\r_alarm_high_warn[5] ),
    .A1(_2208_),
    .S(net52),
    .X(_0543_));
 sky130_fd_sc_hd__mux2_1 _4542_ (.A0(net858),
    .A1(_2209_),
    .S(net52),
    .X(_0544_));
 sky130_fd_sc_hd__mux2_1 _4543_ (.A0(net925),
    .A1(_2210_),
    .S(net52),
    .X(_0545_));
 sky130_fd_sc_hd__mux2_1 _4544_ (.A0(net954),
    .A1(_2211_),
    .S(net51),
    .X(_0546_));
 sky130_fd_sc_hd__a22o_2 _4545_ (.A1(_2212_),
    .A2(_2218_),
    .B1(_2221_),
    .B2(net967),
    .X(_0547_));
 sky130_fd_sc_hd__mux2_1 _4546_ (.A0(net884),
    .A1(_2213_),
    .S(net51),
    .X(_0548_));
 sky130_fd_sc_hd__o22a_2 _4547_ (.A1(_2214_),
    .A2(_2219_),
    .B1(net51),
    .B2(net964),
    .X(_0549_));
 sky130_fd_sc_hd__mux2_1 _4548_ (.A0(\r_alarm_high_warn[12] ),
    .A1(_2215_),
    .S(net51),
    .X(_0550_));
 sky130_fd_sc_hd__mux2_1 _4549_ (.A0(net968),
    .A1(_2216_),
    .S(net51),
    .X(_0551_));
 sky130_fd_sc_hd__mux2_1 _4550_ (.A0(\r_alarm_high_warn[14] ),
    .A1(_2217_),
    .S(net51),
    .X(_0552_));
 sky130_fd_sc_hd__a22o_2 _4551_ (.A1(\wr_data[31] ),
    .A2(_2218_),
    .B1(_2221_),
    .B2(\r_alarm_high_warn[15] ),
    .X(_0553_));
 sky130_fd_sc_hd__and4b_2 _4552_ (.A_N(\wr_addr[8] ),
    .B(\wr_addr[6] ),
    .C(\wr_addr[7] ),
    .D(wr_en),
    .X(_2222_));
 sky130_fd_sc_hd__and4_2 _4553_ (.A(\wr_addr[5] ),
    .B(\wr_addr[4] ),
    .C(_1726_),
    .D(_2222_),
    .X(_2223_));
 sky130_fd_sc_hd__nor2_2 _4554_ (.A(net111),
    .B(net153),
    .Y(_2224_));
 sky130_fd_sc_hd__a22o_2 _4555_ (.A1(\wr_data[0] ),
    .A2(net155),
    .B1(net49),
    .B2(net489),
    .X(_0554_));
 sky130_fd_sc_hd__a22o_2 _4556_ (.A1(_1724_),
    .A2(net155),
    .B1(net49),
    .B2(net486),
    .X(_0555_));
 sky130_fd_sc_hd__a22o_2 _4557_ (.A1(\wr_data[2] ),
    .A2(net155),
    .B1(net49),
    .B2(net582),
    .X(_0556_));
 sky130_fd_sc_hd__a22o_2 _4558_ (.A1(\wr_data[3] ),
    .A2(net155),
    .B1(net49),
    .B2(net507),
    .X(_0557_));
 sky130_fd_sc_hd__a22o_2 _4559_ (.A1(\wr_data[4] ),
    .A2(net155),
    .B1(net49),
    .B2(net513),
    .X(_0558_));
 sky130_fd_sc_hd__a22o_2 _4560_ (.A1(\wr_data[5] ),
    .A2(net153),
    .B1(net45),
    .B2(net491),
    .X(_0559_));
 sky130_fd_sc_hd__a22o_2 _4561_ (.A1(\wr_data[6] ),
    .A2(net155),
    .B1(net49),
    .B2(net516),
    .X(_0560_));
 sky130_fd_sc_hd__a22o_2 _4562_ (.A1(\wr_data[7] ),
    .A2(net153),
    .B1(net46),
    .B2(net527),
    .X(_0561_));
 sky130_fd_sc_hd__a22o_2 _4563_ (.A1(\wr_data[8] ),
    .A2(net153),
    .B1(net46),
    .B2(net539),
    .X(_0562_));
 sky130_fd_sc_hd__a22o_2 _4564_ (.A1(net973),
    .A2(net153),
    .B1(net46),
    .B2(net481),
    .X(_0563_));
 sky130_fd_sc_hd__a22o_2 _4565_ (.A1(\wr_data[10] ),
    .A2(net153),
    .B1(net46),
    .B2(net461),
    .X(_0564_));
 sky130_fd_sc_hd__a22o_2 _4566_ (.A1(\wr_data[11] ),
    .A2(net156),
    .B1(net46),
    .B2(net459),
    .X(_0565_));
 sky130_fd_sc_hd__a22o_2 _4567_ (.A1(\wr_data[12] ),
    .A2(net156),
    .B1(net50),
    .B2(net510),
    .X(_0566_));
 sky130_fd_sc_hd__a22o_2 _4568_ (.A1(\wr_data[13] ),
    .A2(net156),
    .B1(net50),
    .B2(net557),
    .X(_0567_));
 sky130_fd_sc_hd__a22o_2 _4569_ (.A1(\wr_data[14] ),
    .A2(net156),
    .B1(net50),
    .B2(net618),
    .X(_0568_));
 sky130_fd_sc_hd__a22o_2 _4570_ (.A1(\wr_data[15] ),
    .A2(net153),
    .B1(net45),
    .B2(net551),
    .X(_0569_));
 sky130_fd_sc_hd__a22o_2 _4571_ (.A1(\wr_data[16] ),
    .A2(net153),
    .B1(net45),
    .B2(net499),
    .X(_0570_));
 sky130_fd_sc_hd__a22o_2 _4572_ (.A1(\wr_data[17] ),
    .A2(net153),
    .B1(net45),
    .B2(net637),
    .X(_0571_));
 sky130_fd_sc_hd__a22o_2 _4573_ (.A1(\wr_data[18] ),
    .A2(net153),
    .B1(net45),
    .B2(net470),
    .X(_0572_));
 sky130_fd_sc_hd__a22o_2 _4574_ (.A1(net496),
    .A2(net154),
    .B1(net47),
    .B2(net518),
    .X(_0573_));
 sky130_fd_sc_hd__a22o_2 _4575_ (.A1(\wr_data[20] ),
    .A2(net154),
    .B1(net47),
    .B2(net548),
    .X(_0574_));
 sky130_fd_sc_hd__a22o_2 _4576_ (.A1(\wr_data[21] ),
    .A2(net154),
    .B1(net47),
    .B2(net541),
    .X(_0575_));
 sky130_fd_sc_hd__a22o_2 _4577_ (.A1(\wr_data[22] ),
    .A2(net154),
    .B1(net47),
    .B2(net524),
    .X(_0576_));
 sky130_fd_sc_hd__a22o_2 _4578_ (.A1(\wr_data[23] ),
    .A2(net154),
    .B1(net47),
    .B2(net608),
    .X(_0577_));
 sky130_fd_sc_hd__a22o_2 _4579_ (.A1(\wr_data[24] ),
    .A2(net154),
    .B1(net47),
    .B2(net682),
    .X(_0578_));
 sky130_fd_sc_hd__a22o_2 _4580_ (.A1(\wr_data[25] ),
    .A2(net154),
    .B1(net47),
    .B2(net536),
    .X(_0579_));
 sky130_fd_sc_hd__a22o_2 _4581_ (.A1(\wr_data[26] ),
    .A2(net154),
    .B1(net47),
    .B2(net566),
    .X(_0580_));
 sky130_fd_sc_hd__a22o_2 _4582_ (.A1(\wr_data[27] ),
    .A2(net154),
    .B1(net47),
    .B2(net503),
    .X(_0581_));
 sky130_fd_sc_hd__a22o_2 _4583_ (.A1(\wr_data[28] ),
    .A2(net154),
    .B1(net47),
    .B2(net529),
    .X(_0582_));
 sky130_fd_sc_hd__a22o_2 _4584_ (.A1(\wr_data[29] ),
    .A2(net155),
    .B1(net48),
    .B2(net487),
    .X(_0583_));
 sky130_fd_sc_hd__a22o_2 _4585_ (.A1(\wr_data[30] ),
    .A2(net155),
    .B1(net48),
    .B2(net703),
    .X(_0584_));
 sky130_fd_sc_hd__a22o_2 _4586_ (.A1(_2181_),
    .A2(net155),
    .B1(net48),
    .B2(net678),
    .X(_0585_));
 sky130_fd_sc_hd__nand2_2 _4587_ (.A(net347),
    .B(\resp_st[2] ),
    .Y(_2225_));
 sky130_fd_sc_hd__mux2_1 _4588_ (.A0(\resp_val[0] ),
    .A1(\resp_val[8] ),
    .S(net203),
    .X(_2226_));
 sky130_fd_sc_hd__or2_2 _4589_ (.A(net202),
    .B(_2226_),
    .X(_2227_));
 sky130_fd_sc_hd__mux2_1 _4590_ (.A0(\resp_val[16] ),
    .A1(\resp_val[24] ),
    .S(net204),
    .X(_2228_));
 sky130_fd_sc_hd__or2_2 _4591_ (.A(_0768_),
    .B(_2228_),
    .X(_2229_));
 sky130_fd_sc_hd__nor2_2 _4592_ (.A(\resp_idx[2] ),
    .B(_2225_),
    .Y(_2230_));
 sky130_fd_sc_hd__a32o_2 _4593_ (.A1(_2227_),
    .A2(_2229_),
    .A3(_2230_),
    .B1(_2225_),
    .B2(net384),
    .X(_0586_));
 sky130_fd_sc_hd__mux2_1 _4594_ (.A0(\resp_val[1] ),
    .A1(\resp_val[9] ),
    .S(net203),
    .X(_2231_));
 sky130_fd_sc_hd__or2_2 _4595_ (.A(net202),
    .B(_2231_),
    .X(_2232_));
 sky130_fd_sc_hd__mux2_1 _4596_ (.A0(\resp_val[17] ),
    .A1(\resp_val[25] ),
    .S(net204),
    .X(_2233_));
 sky130_fd_sc_hd__or2_2 _4597_ (.A(_0768_),
    .B(_2233_),
    .X(_2234_));
 sky130_fd_sc_hd__a32o_2 _4598_ (.A1(_2230_),
    .A2(_2232_),
    .A3(_2234_),
    .B1(_2225_),
    .B2(net371),
    .X(_0587_));
 sky130_fd_sc_hd__mux2_1 _4599_ (.A0(\resp_val[2] ),
    .A1(\resp_val[10] ),
    .S(net203),
    .X(_2235_));
 sky130_fd_sc_hd__or2_2 _4600_ (.A(net202),
    .B(_2235_),
    .X(_2236_));
 sky130_fd_sc_hd__mux2_1 _4601_ (.A0(\resp_val[18] ),
    .A1(\resp_val[26] ),
    .S(net204),
    .X(_2237_));
 sky130_fd_sc_hd__or2_2 _4602_ (.A(_0768_),
    .B(_2237_),
    .X(_2238_));
 sky130_fd_sc_hd__a32o_2 _4603_ (.A1(_2230_),
    .A2(_2236_),
    .A3(_2238_),
    .B1(_2225_),
    .B2(net363),
    .X(_0588_));
 sky130_fd_sc_hd__mux2_1 _4604_ (.A0(\resp_val[19] ),
    .A1(\resp_val[27] ),
    .S(net204),
    .X(_2239_));
 sky130_fd_sc_hd__or2_2 _4605_ (.A(_0768_),
    .B(_2239_),
    .X(_2240_));
 sky130_fd_sc_hd__mux2_1 _4606_ (.A0(\resp_val[3] ),
    .A1(\resp_val[11] ),
    .S(net203),
    .X(_2241_));
 sky130_fd_sc_hd__or2_2 _4607_ (.A(net202),
    .B(_2241_),
    .X(_2242_));
 sky130_fd_sc_hd__a32o_2 _4608_ (.A1(_2230_),
    .A2(_2240_),
    .A3(_2242_),
    .B1(_2225_),
    .B2(net383),
    .X(_0589_));
 sky130_fd_sc_hd__mux2_1 _4609_ (.A0(\resp_val[4] ),
    .A1(\resp_val[12] ),
    .S(net203),
    .X(_2243_));
 sky130_fd_sc_hd__or2_2 _4610_ (.A(net202),
    .B(_2243_),
    .X(_2244_));
 sky130_fd_sc_hd__mux2_1 _4611_ (.A0(\resp_val[20] ),
    .A1(\resp_val[28] ),
    .S(net204),
    .X(_2245_));
 sky130_fd_sc_hd__or2_2 _4612_ (.A(_0768_),
    .B(_2245_),
    .X(_2246_));
 sky130_fd_sc_hd__a32o_2 _4613_ (.A1(_2230_),
    .A2(_2244_),
    .A3(_2246_),
    .B1(_2225_),
    .B2(net389),
    .X(_0590_));
 sky130_fd_sc_hd__mux2_1 _4614_ (.A0(\resp_val[5] ),
    .A1(\resp_val[13] ),
    .S(net203),
    .X(_2247_));
 sky130_fd_sc_hd__or2_2 _4615_ (.A(net202),
    .B(_2247_),
    .X(_2248_));
 sky130_fd_sc_hd__mux2_1 _4616_ (.A0(\resp_val[21] ),
    .A1(\resp_val[29] ),
    .S(net204),
    .X(_2249_));
 sky130_fd_sc_hd__or2_2 _4617_ (.A(_0768_),
    .B(_2249_),
    .X(_2250_));
 sky130_fd_sc_hd__a32o_2 _4618_ (.A1(_2230_),
    .A2(_2248_),
    .A3(_2250_),
    .B1(_2225_),
    .B2(net368),
    .X(_0591_));
 sky130_fd_sc_hd__mux2_1 _4619_ (.A0(\resp_val[6] ),
    .A1(\resp_val[14] ),
    .S(net203),
    .X(_2251_));
 sky130_fd_sc_hd__or2_2 _4620_ (.A(net202),
    .B(_2251_),
    .X(_2252_));
 sky130_fd_sc_hd__mux2_1 _4621_ (.A0(\resp_val[22] ),
    .A1(\resp_val[30] ),
    .S(net204),
    .X(_2253_));
 sky130_fd_sc_hd__or2_2 _4622_ (.A(_0768_),
    .B(_2253_),
    .X(_2254_));
 sky130_fd_sc_hd__a32o_2 _4623_ (.A1(_2230_),
    .A2(_2252_),
    .A3(_2254_),
    .B1(_2225_),
    .B2(net364),
    .X(_0592_));
 sky130_fd_sc_hd__mux2_1 _4624_ (.A0(\resp_val[23] ),
    .A1(\resp_val[31] ),
    .S(net204),
    .X(_2255_));
 sky130_fd_sc_hd__or2_2 _4625_ (.A(_0768_),
    .B(_2255_),
    .X(_2256_));
 sky130_fd_sc_hd__mux2_1 _4626_ (.A0(\resp_val[7] ),
    .A1(\resp_val[15] ),
    .S(net203),
    .X(_2257_));
 sky130_fd_sc_hd__or2_2 _4627_ (.A(net202),
    .B(_2257_),
    .X(_2258_));
 sky130_fd_sc_hd__a32o_2 _4628_ (.A1(_2230_),
    .A2(_2256_),
    .A3(_2258_),
    .B1(_2225_),
    .B2(net366),
    .X(_0593_));
 sky130_fd_sc_hd__nor2_2 _4629_ (.A(\rd_addr[8] ),
    .B(net181),
    .Y(_2259_));
 sky130_fd_sc_hd__or2_2 _4630_ (.A(\rd_addr[3] ),
    .B(\rd_addr[2] ),
    .X(_2260_));
 sky130_fd_sc_hd__nor2_2 _4631_ (.A(\rd_addr[7] ),
    .B(\rd_addr[6] ),
    .Y(_2261_));
 sky130_fd_sc_hd__or4_2 _4632_ (.A(\rd_addr[5] ),
    .B(\rd_addr[4] ),
    .C(\rd_addr[7] ),
    .D(\rd_addr[6] ),
    .X(_2262_));
 sky130_fd_sc_hd__nor2_2 _4633_ (.A(_2260_),
    .B(_2262_),
    .Y(_2263_));
 sky130_fd_sc_hd__and3_2 _4634_ (.A(\rd_addr[5] ),
    .B(\rd_addr[4] ),
    .C(_2261_),
    .X(_2264_));
 sky130_fd_sc_hd__and3b_2 _4635_ (.A_N(\rd_addr[3] ),
    .B(\rd_addr[2] ),
    .C(_2264_),
    .X(_2265_));
 sky130_fd_sc_hd__nand2b_2 _4636_ (.A_N(\rd_addr[2] ),
    .B(\rd_addr[3] ),
    .Y(_2266_));
 sky130_fd_sc_hd__or4b_2 _4637_ (.A(\rd_addr[4] ),
    .B(\rd_addr[7] ),
    .C(\rd_addr[6] ),
    .D_N(\rd_addr[5] ),
    .X(_2267_));
 sky130_fd_sc_hd__nor2_2 _4638_ (.A(_2266_),
    .B(_2267_),
    .Y(_2268_));
 sky130_fd_sc_hd__nor3b_2 _4639_ (.A(_2262_),
    .B(\rd_addr[3] ),
    .C_N(\rd_addr[2] ),
    .Y(_2269_));
 sky130_fd_sc_hd__or4b_2 _4640_ (.A(\rd_addr[5] ),
    .B(\rd_addr[4] ),
    .C(\rd_addr[7] ),
    .D_N(\rd_addr[6] ),
    .X(_2270_));
 sky130_fd_sc_hd__nor2_2 _4641_ (.A(_2260_),
    .B(_2270_),
    .Y(_2271_));
 sky130_fd_sc_hd__nand2_2 _4642_ (.A(\rd_addr[3] ),
    .B(\rd_addr[2] ),
    .Y(_2272_));
 sky130_fd_sc_hd__and4_2 _4643_ (.A(\rd_addr[3] ),
    .B(\rd_addr[2] ),
    .C(\rd_addr[5] ),
    .D(\rd_addr[4] ),
    .X(_2273_));
 sky130_fd_sc_hd__and2_2 _4644_ (.A(_2261_),
    .B(_2273_),
    .X(_2274_));
 sky130_fd_sc_hd__nor2_2 _4645_ (.A(_2270_),
    .B(_2272_),
    .Y(_2275_));
 sky130_fd_sc_hd__and3_2 _4646_ (.A(\rd_addr[7] ),
    .B(\rd_addr[6] ),
    .C(_2273_),
    .X(_2276_));
 sky130_fd_sc_hd__and4bb_2 _4647_ (.A_N(_2260_),
    .B_N(\rd_addr[5] ),
    .C(\rd_addr[4] ),
    .D(_2261_),
    .X(_2277_));
 sky130_fd_sc_hd__nor2_2 _4648_ (.A(_2262_),
    .B(_2272_),
    .Y(_2278_));
 sky130_fd_sc_hd__or4bb_2 _4649_ (.A(\rd_addr[5] ),
    .B(\rd_addr[7] ),
    .C_N(\rd_addr[6] ),
    .D_N(\rd_addr[4] ),
    .X(_2279_));
 sky130_fd_sc_hd__nor2_2 _4650_ (.A(_2266_),
    .B(_2279_),
    .Y(_2280_));
 sky130_fd_sc_hd__and3b_2 _4651_ (.A_N(\rd_addr[2] ),
    .B(_2264_),
    .C(\rd_addr[3] ),
    .X(_2281_));
 sky130_fd_sc_hd__nor2_2 _4652_ (.A(_2272_),
    .B(_2279_),
    .Y(_2282_));
 sky130_fd_sc_hd__a22o_2 _4653_ (.A1(\r_ctrl[0] ),
    .A2(net145),
    .B1(net137),
    .B2(\r_scratch[0] ),
    .X(_2283_));
 sky130_fd_sc_hd__a221o_2 _4654_ (.A1(\r_alarm_high_warn[0] ),
    .A2(net143),
    .B1(net119),
    .B2(\r_error_cnt[0] ),
    .C1(_2283_),
    .X(_2284_));
 sky130_fd_sc_hd__a221o_2 _4655_ (.A1(\r_sample_period[0] ),
    .A2(net130),
    .B1(net88),
    .B2(\r_temp_max[0] ),
    .C1(net148),
    .X(_2285_));
 sky130_fd_sc_hd__a221o_2 _4656_ (.A1(\r_temp_min[0] ),
    .A2(net90),
    .B1(net146),
    .B2(\r_temp_filtered[0] ),
    .C1(_2285_),
    .X(_2286_));
 sky130_fd_sc_hd__a22o_2 _4657_ (.A1(\r_i2c_cfg[0] ),
    .A2(net134),
    .B1(net123),
    .B2(\r_sample_cnt[0] ),
    .X(_2287_));
 sky130_fd_sc_hd__a221o_2 _4658_ (.A1(\r_alarm_low_warn[0] ),
    .A2(net141),
    .B1(net139),
    .B2(\hyst_q[4] ),
    .C1(_2287_),
    .X(_2288_));
 sky130_fd_sc_hd__or3_2 _4659_ (.A(_2284_),
    .B(_2286_),
    .C(_2288_),
    .X(_2289_));
 sky130_fd_sc_hd__a22o_2 _4660_ (.A1(net630),
    .A2(net182),
    .B1(net151),
    .B2(_2289_),
    .X(_0594_));
 sky130_fd_sc_hd__nor2_2 _4661_ (.A(_2262_),
    .B(_2266_),
    .Y(_2290_));
 sky130_fd_sc_hd__a22o_2 _4662_ (.A1(\r_alarm_high_warn[1] ),
    .A2(net143),
    .B1(net139),
    .B2(\hyst_q[5] ),
    .X(_2291_));
 sky130_fd_sc_hd__a22o_2 _4663_ (.A1(\r_temp_min[1] ),
    .A2(net90),
    .B1(net146),
    .B2(\r_temp_filtered[1] ),
    .X(_2292_));
 sky130_fd_sc_hd__a221o_2 _4664_ (.A1(\r_alarm_low_warn[1] ),
    .A2(net141),
    .B1(net88),
    .B2(\r_temp_max[1] ),
    .C1(_2292_),
    .X(_2293_));
 sky130_fd_sc_hd__a22o_2 _4665_ (.A1(\r_i2c_cfg[1] ),
    .A2(net134),
    .B1(net115),
    .B2(f_sample_valid),
    .X(_2294_));
 sky130_fd_sc_hd__a221o_2 _4666_ (.A1(\r_sample_period[1] ),
    .A2(net131),
    .B1(net119),
    .B2(\r_error_cnt[1] ),
    .C1(_2291_),
    .X(_2295_));
 sky130_fd_sc_hd__a221o_2 _4667_ (.A1(\r_scratch[1] ),
    .A2(net138),
    .B1(net124),
    .B2(\r_sample_cnt[1] ),
    .C1(_2294_),
    .X(_2296_));
 sky130_fd_sc_hd__or3_2 _4668_ (.A(_2293_),
    .B(_2295_),
    .C(_2296_),
    .X(_2297_));
 sky130_fd_sc_hd__a22o_2 _4669_ (.A1(net517),
    .A2(net184),
    .B1(net151),
    .B2(_2297_),
    .X(_0595_));
 sky130_fd_sc_hd__a22o_2 _4670_ (.A1(\r_alarm_high_warn[2] ),
    .A2(net144),
    .B1(net134),
    .B2(\r_i2c_cfg[2] ),
    .X(_2298_));
 sky130_fd_sc_hd__a221o_2 _4671_ (.A1(\r_scratch[2] ),
    .A2(net138),
    .B1(net123),
    .B2(\r_sample_cnt[2] ),
    .C1(_2298_),
    .X(_2299_));
 sky130_fd_sc_hd__a22o_2 _4672_ (.A1(\r_temp_filtered[2] ),
    .A2(net147),
    .B1(net89),
    .B2(\r_temp_max[2] ),
    .X(_2300_));
 sky130_fd_sc_hd__a221o_2 _4673_ (.A1(\r_temp_min[2] ),
    .A2(net91),
    .B1(net142),
    .B2(\r_alarm_low_warn[2] ),
    .C1(_2300_),
    .X(_2301_));
 sky130_fd_sc_hd__a22o_2 _4674_ (.A1(\r_error_cnt[2] ),
    .A2(net117),
    .B1(net115),
    .B2(f_filter_init),
    .X(_2302_));
 sky130_fd_sc_hd__a221o_2 _4675_ (.A1(\hyst_q[6] ),
    .A2(net140),
    .B1(net130),
    .B2(\r_sample_period[2] ),
    .C1(_2302_),
    .X(_2303_));
 sky130_fd_sc_hd__or3_2 _4676_ (.A(_2299_),
    .B(_2301_),
    .C(_2303_),
    .X(_2304_));
 sky130_fd_sc_hd__a22o_2 _4677_ (.A1(net622),
    .A2(net182),
    .B1(net151),
    .B2(_2304_),
    .X(_0596_));
 sky130_fd_sc_hd__a22o_2 _4678_ (.A1(\r_ctrl[3] ),
    .A2(net145),
    .B1(net130),
    .B2(\r_sample_period[3] ),
    .X(_2305_));
 sky130_fd_sc_hd__a221o_2 _4679_ (.A1(\r_i2c_cfg[3] ),
    .A2(net134),
    .B1(net89),
    .B2(\r_temp_max[3] ),
    .C1(_2305_),
    .X(_2306_));
 sky130_fd_sc_hd__a22o_2 _4680_ (.A1(\r_scratch[3] ),
    .A2(net138),
    .B1(net123),
    .B2(\r_sample_cnt[3] ),
    .X(_2307_));
 sky130_fd_sc_hd__a221o_2 _4681_ (.A1(\r_alarm_low_warn[3] ),
    .A2(net142),
    .B1(net115),
    .B2(f_nack),
    .C1(_2307_),
    .X(_2308_));
 sky130_fd_sc_hd__a221o_2 _4682_ (.A1(\r_alarm_high_warn[3] ),
    .A2(net144),
    .B1(net140),
    .B2(\hyst_q[7] ),
    .C1(_2308_),
    .X(_2309_));
 sky130_fd_sc_hd__a211o_2 _4683_ (.A1(\r_error_cnt[3] ),
    .A2(net119),
    .B1(_2306_),
    .C1(_2309_),
    .X(_2310_));
 sky130_fd_sc_hd__a221o_2 _4684_ (.A1(\r_temp_min[3] ),
    .A2(net91),
    .B1(net147),
    .B2(\r_temp_filtered[3] ),
    .C1(_2310_),
    .X(_2311_));
 sky130_fd_sc_hd__a22o_2 _4685_ (.A1(net585),
    .A2(net182),
    .B1(net151),
    .B2(_2311_),
    .X(_0597_));
 sky130_fd_sc_hd__nor2_2 _4686_ (.A(_2260_),
    .B(_2267_),
    .Y(_2312_));
 sky130_fd_sc_hd__a22o_2 _4687_ (.A1(\r_temp_min[4] ),
    .A2(net91),
    .B1(net147),
    .B2(\r_temp_filtered[4] ),
    .X(_2313_));
 sky130_fd_sc_hd__a221o_2 _4688_ (.A1(\r_alarm_low_warn[4] ),
    .A2(net142),
    .B1(net89),
    .B2(\r_temp_max[4] ),
    .C1(_2313_),
    .X(_2314_));
 sky130_fd_sc_hd__a22o_2 _4689_ (.A1(\r_ctrl[4] ),
    .A2(net145),
    .B1(net140),
    .B2(\hyst_q[8] ),
    .X(_2315_));
 sky130_fd_sc_hd__a221o_2 _4690_ (.A1(\r_alarm_high_warn[4] ),
    .A2(net144),
    .B1(net134),
    .B2(\r_i2c_cfg[4] ),
    .C1(_2315_),
    .X(_2316_));
 sky130_fd_sc_hd__a22o_2 _4691_ (.A1(\r_error_cnt[4] ),
    .A2(net120),
    .B1(net115),
    .B2(f_timeout),
    .X(_2317_));
 sky130_fd_sc_hd__a221o_2 _4692_ (.A1(\r_scratch[4] ),
    .A2(net138),
    .B1(net123),
    .B2(\r_sample_cnt[4] ),
    .C1(_2317_),
    .X(_2318_));
 sky130_fd_sc_hd__a221o_2 _4693_ (.A1(\r_sample_period[4] ),
    .A2(net131),
    .B1(net114),
    .B2(\r_temp_raw[4] ),
    .C1(net148),
    .X(_2319_));
 sky130_fd_sc_hd__or3_2 _4694_ (.A(_2316_),
    .B(_2318_),
    .C(_2319_),
    .X(_2320_));
 sky130_fd_sc_hd__or2_2 _4695_ (.A(_2314_),
    .B(_2320_),
    .X(_2321_));
 sky130_fd_sc_hd__a22o_2 _4696_ (.A1(net626),
    .A2(net182),
    .B1(net152),
    .B2(_2321_),
    .X(_0598_));
 sky130_fd_sc_hd__a22o_2 _4697_ (.A1(\r_ctrl[5] ),
    .A2(net145),
    .B1(net137),
    .B2(\r_scratch[5] ),
    .X(_2322_));
 sky130_fd_sc_hd__a221o_2 _4698_ (.A1(\r_error_cnt[5] ),
    .A2(net120),
    .B1(net115),
    .B2(f_range),
    .C1(_2322_),
    .X(_2323_));
 sky130_fd_sc_hd__a22o_2 _4699_ (.A1(\r_temp_max[5] ),
    .A2(net89),
    .B1(net114),
    .B2(\r_temp_raw[5] ),
    .X(_2324_));
 sky130_fd_sc_hd__a221o_2 _4700_ (.A1(\r_temp_filtered[5] ),
    .A2(net147),
    .B1(net142),
    .B2(\r_alarm_low_warn[5] ),
    .C1(_2324_),
    .X(_2325_));
 sky130_fd_sc_hd__a221o_2 _4701_ (.A1(\r_temp_min[5] ),
    .A2(net91),
    .B1(net131),
    .B2(\r_sample_period[5] ),
    .C1(net148),
    .X(_2326_));
 sky130_fd_sc_hd__a22o_2 _4702_ (.A1(\r_alarm_high_warn[5] ),
    .A2(net144),
    .B1(net140),
    .B2(\hyst_q[9] ),
    .X(_2327_));
 sky130_fd_sc_hd__a2111o_2 _4703_ (.A1(\r_i2c_cfg[5] ),
    .A2(net134),
    .B1(_2325_),
    .C1(_2326_),
    .D1(_2327_),
    .X(_2328_));
 sky130_fd_sc_hd__a211o_2 _4704_ (.A1(\r_sample_cnt[5] ),
    .A2(_2280_),
    .B1(_2323_),
    .C1(_2328_),
    .X(_2329_));
 sky130_fd_sc_hd__a22o_2 _4705_ (.A1(net627),
    .A2(net184),
    .B1(_2259_),
    .B2(_2329_),
    .X(_0599_));
 sky130_fd_sc_hd__a22o_2 _4706_ (.A1(\r_alarm_high_warn[6] ),
    .A2(net144),
    .B1(net142),
    .B2(\r_alarm_low_warn[6] ),
    .X(_2330_));
 sky130_fd_sc_hd__a221o_2 _4707_ (.A1(\r_temp_min[6] ),
    .A2(net91),
    .B1(net138),
    .B2(\r_scratch[6] ),
    .C1(_2330_),
    .X(_2331_));
 sky130_fd_sc_hd__a22o_2 _4708_ (.A1(\hyst_q[10] ),
    .A2(net140),
    .B1(net114),
    .B2(\r_temp_raw[6] ),
    .X(_2332_));
 sky130_fd_sc_hd__a221o_2 _4709_ (.A1(\r_sample_period[6] ),
    .A2(net131),
    .B1(net89),
    .B2(\r_temp_max[6] ),
    .C1(_2332_),
    .X(_2333_));
 sky130_fd_sc_hd__a22o_2 _4710_ (.A1(\r_temp_filtered[6] ),
    .A2(net147),
    .B1(net121),
    .B2(\r_error_cnt[6] ),
    .X(_2334_));
 sky130_fd_sc_hd__a221o_2 _4711_ (.A1(\r_i2c_cfg[6] ),
    .A2(net134),
    .B1(_2280_),
    .B2(\r_sample_cnt[6] ),
    .C1(_2334_),
    .X(_2335_));
 sky130_fd_sc_hd__or2_2 _4712_ (.A(_2333_),
    .B(_2335_),
    .X(_2336_));
 sky130_fd_sc_hd__or2_2 _4713_ (.A(_2331_),
    .B(_2336_),
    .X(_2337_));
 sky130_fd_sc_hd__a22o_2 _4714_ (.A1(net575),
    .A2(net182),
    .B1(net151),
    .B2(_2337_),
    .X(_0600_));
 sky130_fd_sc_hd__a22o_2 _4715_ (.A1(\r_temp_filtered[7] ),
    .A2(net147),
    .B1(net140),
    .B2(\hyst_q[11] ),
    .X(_2338_));
 sky130_fd_sc_hd__a221o_2 _4716_ (.A1(\r_sample_cnt[7] ),
    .A2(_2280_),
    .B1(net114),
    .B2(\r_temp_raw[7] ),
    .C1(_2338_),
    .X(_2339_));
 sky130_fd_sc_hd__a22o_2 _4717_ (.A1(\r_alarm_high_warn[7] ),
    .A2(net144),
    .B1(net117),
    .B2(\r_error_cnt[7] ),
    .X(_2340_));
 sky130_fd_sc_hd__a221o_2 _4718_ (.A1(\r_alarm_low_warn[7] ),
    .A2(net142),
    .B1(net89),
    .B2(\r_temp_max[7] ),
    .C1(_2340_),
    .X(_2341_));
 sky130_fd_sc_hd__a211o_2 _4719_ (.A1(\r_sample_period[7] ),
    .A2(net130),
    .B1(_2339_),
    .C1(_2341_),
    .X(_2342_));
 sky130_fd_sc_hd__a221o_2 _4720_ (.A1(\r_temp_min[7] ),
    .A2(net91),
    .B1(net137),
    .B2(\r_scratch[7] ),
    .C1(_2342_),
    .X(_2343_));
 sky130_fd_sc_hd__a22o_2 _4721_ (.A1(net625),
    .A2(net182),
    .B1(net152),
    .B2(_2343_),
    .X(_0601_));
 sky130_fd_sc_hd__a22o_2 _4722_ (.A1(\r_alarm_cfg[8] ),
    .A2(net139),
    .B1(net117),
    .B2(\r_error_cnt[8] ),
    .X(_2344_));
 sky130_fd_sc_hd__a22o_2 _4723_ (.A1(\r_temp_filtered[8] ),
    .A2(net146),
    .B1(_2312_),
    .B2(\r_temp_raw[8] ),
    .X(_2345_));
 sky130_fd_sc_hd__a221o_2 _4724_ (.A1(\r_alarm_low_warn[8] ),
    .A2(net141),
    .B1(net126),
    .B2(\r_sample_cnt[8] ),
    .C1(_2344_),
    .X(_2346_));
 sky130_fd_sc_hd__a221o_2 _4725_ (.A1(\r_temp_min[8] ),
    .A2(net90),
    .B1(net88),
    .B2(\r_temp_max[8] ),
    .C1(_2345_),
    .X(_2347_));
 sky130_fd_sc_hd__a211o_2 _4726_ (.A1(\r_scratch[8] ),
    .A2(net137),
    .B1(_2346_),
    .C1(_2347_),
    .X(_2348_));
 sky130_fd_sc_hd__a221o_2 _4727_ (.A1(\r_alarm_high_warn[8] ),
    .A2(net143),
    .B1(net130),
    .B2(\r_sample_period[8] ),
    .C1(_2348_),
    .X(_2349_));
 sky130_fd_sc_hd__a22o_2 _4728_ (.A1(net644),
    .A2(net182),
    .B1(net151),
    .B2(_2349_),
    .X(_0602_));
 sky130_fd_sc_hd__a22o_2 _4729_ (.A1(\r_alarm_high_warn[9] ),
    .A2(net143),
    .B1(_2290_),
    .B2(net5),
    .X(_2350_));
 sky130_fd_sc_hd__a221o_2 _4730_ (.A1(\r_temp_min[9] ),
    .A2(net90),
    .B1(net126),
    .B2(\r_sample_cnt[9] ),
    .C1(_2350_),
    .X(_2351_));
 sky130_fd_sc_hd__a22o_2 _4731_ (.A1(\r_sample_period[9] ),
    .A2(net130),
    .B1(_2312_),
    .B2(\r_temp_raw[9] ),
    .X(_2352_));
 sky130_fd_sc_hd__a221o_2 _4732_ (.A1(\r_temp_max[9] ),
    .A2(net88),
    .B1(net117),
    .B2(\r_error_cnt[9] ),
    .C1(_2352_),
    .X(_2353_));
 sky130_fd_sc_hd__a221o_2 _4733_ (.A1(\r_temp_filtered[9] ),
    .A2(net146),
    .B1(net139),
    .B2(\r_alarm_cfg[9] ),
    .C1(_2353_),
    .X(_2354_));
 sky130_fd_sc_hd__a211o_2 _4734_ (.A1(\r_scratch[9] ),
    .A2(net137),
    .B1(_2351_),
    .C1(_2354_),
    .X(_2355_));
 sky130_fd_sc_hd__a221o_2 _4735_ (.A1(\r_ctrl[9] ),
    .A2(net145),
    .B1(net141),
    .B2(\r_alarm_low_warn[9] ),
    .C1(_2355_),
    .X(_2356_));
 sky130_fd_sc_hd__a22o_2 _4736_ (.A1(net629),
    .A2(net184),
    .B1(net151),
    .B2(_2356_),
    .X(_0603_));
 sky130_fd_sc_hd__a22o_2 _4737_ (.A1(\r_alarm_low_warn[10] ),
    .A2(net141),
    .B1(net88),
    .B2(\r_temp_max[10] ),
    .X(_2357_));
 sky130_fd_sc_hd__a22o_2 _4738_ (.A1(\r_alarm_high_warn[10] ),
    .A2(net143),
    .B1(net126),
    .B2(\r_sample_cnt[10] ),
    .X(_2358_));
 sky130_fd_sc_hd__a22o_2 _4739_ (.A1(\r_scratch[10] ),
    .A2(net137),
    .B1(_2290_),
    .B2(net4),
    .X(_2359_));
 sky130_fd_sc_hd__a221o_2 _4740_ (.A1(\r_temp_min[10] ),
    .A2(net90),
    .B1(net146),
    .B2(\r_temp_filtered[10] ),
    .C1(_2359_),
    .X(_2360_));
 sky130_fd_sc_hd__a211o_2 _4741_ (.A1(\r_error_cnt[10] ),
    .A2(net117),
    .B1(_2358_),
    .C1(_2360_),
    .X(_2361_));
 sky130_fd_sc_hd__a221o_2 _4742_ (.A1(\r_alarm_cfg[10] ),
    .A2(net139),
    .B1(net130),
    .B2(\r_sample_period[10] ),
    .C1(_2361_),
    .X(_2362_));
 sky130_fd_sc_hd__a211o_2 _4743_ (.A1(\r_temp_raw[10] ),
    .A2(net114),
    .B1(_2357_),
    .C1(_2362_),
    .X(_2363_));
 sky130_fd_sc_hd__a22o_2 _4744_ (.A1(net647),
    .A2(net183),
    .B1(net151),
    .B2(_2363_),
    .X(_0604_));
 sky130_fd_sc_hd__a22o_2 _4745_ (.A1(\r_alarm_high_warn[11] ),
    .A2(net143),
    .B1(net126),
    .B2(\r_sample_cnt[11] ),
    .X(_2364_));
 sky130_fd_sc_hd__a22o_2 _4746_ (.A1(\r_temp_min[11] ),
    .A2(net90),
    .B1(net146),
    .B2(\r_temp_filtered[11] ),
    .X(_2365_));
 sky130_fd_sc_hd__a221o_2 _4747_ (.A1(\r_alarm_low_warn[11] ),
    .A2(net141),
    .B1(net88),
    .B2(\r_temp_max[11] ),
    .C1(_2365_),
    .X(_2366_));
 sky130_fd_sc_hd__a221o_2 _4748_ (.A1(\r_alarm_cfg[11] ),
    .A2(net139),
    .B1(net117),
    .B2(\r_error_cnt[11] ),
    .C1(_2364_),
    .X(_2367_));
 sky130_fd_sc_hd__a22o_2 _4749_ (.A1(\r_sample_period[11] ),
    .A2(net130),
    .B1(net114),
    .B2(\r_temp_raw[11] ),
    .X(_2368_));
 sky130_fd_sc_hd__a211o_2 _4750_ (.A1(\r_scratch[11] ),
    .A2(net137),
    .B1(_2368_),
    .C1(net148),
    .X(_2369_));
 sky130_fd_sc_hd__or3_2 _4751_ (.A(_2366_),
    .B(_2367_),
    .C(_2369_),
    .X(_2370_));
 sky130_fd_sc_hd__a22o_2 _4752_ (.A1(net584),
    .A2(net183),
    .B1(net151),
    .B2(_2370_),
    .X(_0605_));
 sky130_fd_sc_hd__a22o_2 _4753_ (.A1(\r_temp_filtered[12] ),
    .A2(net146),
    .B1(net114),
    .B2(\r_temp_raw[12] ),
    .X(_2371_));
 sky130_fd_sc_hd__a221o_2 _4754_ (.A1(\r_alarm_cfg[12] ),
    .A2(net139),
    .B1(net116),
    .B2(\r_error_cnt[12] ),
    .C1(_2371_),
    .X(_2372_));
 sky130_fd_sc_hd__a22o_2 _4755_ (.A1(\r_alarm_low_warn[12] ),
    .A2(net141),
    .B1(net129),
    .B2(\r_sample_period[12] ),
    .X(_2373_));
 sky130_fd_sc_hd__a221o_2 _4756_ (.A1(\r_temp_min[12] ),
    .A2(net90),
    .B1(net137),
    .B2(\r_scratch[12] ),
    .C1(_2373_),
    .X(_2374_));
 sky130_fd_sc_hd__a211o_2 _4757_ (.A1(\r_sample_cnt[12] ),
    .A2(net126),
    .B1(_2372_),
    .C1(_2374_),
    .X(_2375_));
 sky130_fd_sc_hd__a221o_2 _4758_ (.A1(\r_alarm_high_warn[12] ),
    .A2(net143),
    .B1(net88),
    .B2(\r_temp_max[12] ),
    .C1(_2375_),
    .X(_2376_));
 sky130_fd_sc_hd__a22o_2 _4759_ (.A1(net595),
    .A2(net183),
    .B1(net152),
    .B2(_2376_),
    .X(_0606_));
 sky130_fd_sc_hd__o21a_2 _4760_ (.A1(net4),
    .A2(net5),
    .B1(_2290_),
    .X(_2377_));
 sky130_fd_sc_hd__a22o_2 _4761_ (.A1(\r_temp_filtered[13] ),
    .A2(net146),
    .B1(net143),
    .B2(\r_alarm_high_warn[13] ),
    .X(_2378_));
 sky130_fd_sc_hd__a221o_2 _4762_ (.A1(\r_scratch[13] ),
    .A2(net137),
    .B1(net88),
    .B2(\r_temp_max[13] ),
    .C1(_2378_),
    .X(_2379_));
 sky130_fd_sc_hd__a22o_2 _4763_ (.A1(\r_alarm_cfg[13] ),
    .A2(net139),
    .B1(net114),
    .B2(\r_temp_raw[13] ),
    .X(_2380_));
 sky130_fd_sc_hd__a221o_2 _4764_ (.A1(\r_temp_min[13] ),
    .A2(net90),
    .B1(net116),
    .B2(\r_error_cnt[13] ),
    .C1(_2380_),
    .X(_2381_));
 sky130_fd_sc_hd__a2111o_2 _4765_ (.A1(\r_sample_cnt[13] ),
    .A2(net125),
    .B1(_2377_),
    .C1(_2379_),
    .D1(_2381_),
    .X(_2382_));
 sky130_fd_sc_hd__a221o_2 _4766_ (.A1(\r_alarm_low_warn[13] ),
    .A2(net141),
    .B1(net130),
    .B2(\r_sample_period[13] ),
    .C1(_2382_),
    .X(_2383_));
 sky130_fd_sc_hd__a22o_2 _4767_ (.A1(net578),
    .A2(net182),
    .B1(net152),
    .B2(_2383_),
    .X(_0607_));
 sky130_fd_sc_hd__a22o_2 _4768_ (.A1(\r_alarm_high_warn[14] ),
    .A2(net143),
    .B1(net125),
    .B2(\r_sample_cnt[14] ),
    .X(_2384_));
 sky130_fd_sc_hd__a221o_2 _4769_ (.A1(\r_alarm_low_warn[14] ),
    .A2(net141),
    .B1(net131),
    .B2(\r_sample_period[14] ),
    .C1(_2384_),
    .X(_2385_));
 sky130_fd_sc_hd__a22o_2 _4770_ (.A1(\r_error_cnt[14] ),
    .A2(net121),
    .B1(net114),
    .B2(\r_temp_raw[14] ),
    .X(_2386_));
 sky130_fd_sc_hd__a221o_2 _4771_ (.A1(\r_temp_min[14] ),
    .A2(net90),
    .B1(net137),
    .B2(\r_scratch[14] ),
    .C1(_2386_),
    .X(_2387_));
 sky130_fd_sc_hd__a22o_2 _4772_ (.A1(\r_temp_filtered[14] ),
    .A2(net146),
    .B1(net88),
    .B2(\r_temp_max[14] ),
    .X(_2388_));
 sky130_fd_sc_hd__a2111o_2 _4773_ (.A1(\r_alarm_cfg[14] ),
    .A2(net139),
    .B1(_2387_),
    .C1(_2388_),
    .D1(net148),
    .X(_2389_));
 sky130_fd_sc_hd__or2_2 _4774_ (.A(_2385_),
    .B(_2389_),
    .X(_2390_));
 sky130_fd_sc_hd__a22o_2 _4775_ (.A1(net599),
    .A2(net182),
    .B1(net151),
    .B2(_2390_),
    .X(_0608_));
 sky130_fd_sc_hd__a22o_2 _4776_ (.A1(\r_alarm_low_warn[15] ),
    .A2(net141),
    .B1(net88),
    .B2(\r_temp_max[15] ),
    .X(_2391_));
 sky130_fd_sc_hd__a221o_2 _4777_ (.A1(\r_temp_min[15] ),
    .A2(net90),
    .B1(net143),
    .B2(\r_alarm_high_warn[15] ),
    .C1(_2391_),
    .X(_2392_));
 sky130_fd_sc_hd__a221o_2 _4778_ (.A1(\r_temp_filtered[15] ),
    .A2(net146),
    .B1(net114),
    .B2(\r_temp_raw[15] ),
    .C1(_2392_),
    .X(_2393_));
 sky130_fd_sc_hd__a22o_2 _4779_ (.A1(\r_scratch[15] ),
    .A2(net136),
    .B1(net128),
    .B2(\r_sample_period[15] ),
    .X(_2394_));
 sky130_fd_sc_hd__a22o_2 _4780_ (.A1(\r_alarm_cfg[15] ),
    .A2(net139),
    .B1(net121),
    .B2(\r_error_cnt[15] ),
    .X(_2395_));
 sky130_fd_sc_hd__a211o_2 _4781_ (.A1(\r_sample_cnt[15] ),
    .A2(net126),
    .B1(_2394_),
    .C1(_2395_),
    .X(_2396_));
 sky130_fd_sc_hd__or2_2 _4782_ (.A(_2393_),
    .B(_2396_),
    .X(_2397_));
 sky130_fd_sc_hd__a22o_2 _4783_ (.A1(net573),
    .A2(net182),
    .B1(net152),
    .B2(_2397_),
    .X(_0609_));
 sky130_fd_sc_hd__or2_2 _4784_ (.A(_2263_),
    .B(_2393_),
    .X(_2398_));
 sky130_fd_sc_hd__a22o_2 _4785_ (.A1(\r_i2c_cfg[16] ),
    .A2(net132),
    .B1(net117),
    .B2(\r_error_cnt[16] ),
    .X(_2399_));
 sky130_fd_sc_hd__a22o_2 _4786_ (.A1(\r_scratch[16] ),
    .A2(net136),
    .B1(_2290_),
    .B2(alarm_latch_lo),
    .X(_2400_));
 sky130_fd_sc_hd__a221o_2 _4787_ (.A1(\r_sample_period[16] ),
    .A2(net128),
    .B1(net126),
    .B2(\r_sample_cnt[16] ),
    .C1(_2400_),
    .X(_2401_));
 sky130_fd_sc_hd__or3_2 _4788_ (.A(_2398_),
    .B(_2399_),
    .C(_2401_),
    .X(_2402_));
 sky130_fd_sc_hd__a22o_2 _4789_ (.A1(net642),
    .A2(net180),
    .B1(net149),
    .B2(_2402_),
    .X(_0610_));
 sky130_fd_sc_hd__a22o_2 _4790_ (.A1(\r_scratch[17] ),
    .A2(net136),
    .B1(net117),
    .B2(\r_error_cnt[17] ),
    .X(_2403_));
 sky130_fd_sc_hd__a22o_2 _4791_ (.A1(\r_i2c_cfg[17] ),
    .A2(net132),
    .B1(_2290_),
    .B2(alarm_latch_hi),
    .X(_2404_));
 sky130_fd_sc_hd__a221o_2 _4792_ (.A1(\r_sample_period[17] ),
    .A2(net128),
    .B1(net126),
    .B2(\r_sample_cnt[17] ),
    .C1(_2404_),
    .X(_2405_));
 sky130_fd_sc_hd__or3_2 _4793_ (.A(_2398_),
    .B(_2403_),
    .C(_2405_),
    .X(_2406_));
 sky130_fd_sc_hd__a22o_2 _4794_ (.A1(net540),
    .A2(net184),
    .B1(net150),
    .B2(_2406_),
    .X(_0611_));
 sky130_fd_sc_hd__a22o_2 _4795_ (.A1(\r_scratch[18] ),
    .A2(net136),
    .B1(net128),
    .B2(\r_sample_period[18] ),
    .X(_2407_));
 sky130_fd_sc_hd__a22o_2 _4796_ (.A1(\r_i2c_cfg[18] ),
    .A2(net132),
    .B1(net118),
    .B2(\r_error_cnt[18] ),
    .X(_2408_));
 sky130_fd_sc_hd__a2111o_2 _4797_ (.A1(\r_sample_cnt[18] ),
    .A2(net122),
    .B1(net34),
    .C1(_2407_),
    .D1(_2408_),
    .X(_2409_));
 sky130_fd_sc_hd__a22o_2 _4798_ (.A1(net569),
    .A2(net180),
    .B1(net149),
    .B2(_2409_),
    .X(_0612_));
 sky130_fd_sc_hd__a22o_2 _4799_ (.A1(\r_sample_period[19] ),
    .A2(net127),
    .B1(net122),
    .B2(\r_sample_cnt[19] ),
    .X(_2410_));
 sky130_fd_sc_hd__a22o_2 _4800_ (.A1(\r_i2c_cfg[19] ),
    .A2(net132),
    .B1(net118),
    .B2(\r_error_cnt[19] ),
    .X(_2411_));
 sky130_fd_sc_hd__a2111o_2 _4801_ (.A1(\r_scratch[19] ),
    .A2(net135),
    .B1(net34),
    .C1(_2410_),
    .D1(_2411_),
    .X(_2412_));
 sky130_fd_sc_hd__a22o_2 _4802_ (.A1(net561),
    .A2(net180),
    .B1(net149),
    .B2(_2412_),
    .X(_0613_));
 sky130_fd_sc_hd__a22o_2 _4803_ (.A1(\r_sample_period[20] ),
    .A2(net127),
    .B1(net118),
    .B2(\r_error_cnt[20] ),
    .X(_2413_));
 sky130_fd_sc_hd__a22o_2 _4804_ (.A1(\r_scratch[20] ),
    .A2(net135),
    .B1(net132),
    .B2(\r_i2c_cfg[20] ),
    .X(_2414_));
 sky130_fd_sc_hd__a2111o_2 _4805_ (.A1(\r_sample_cnt[20] ),
    .A2(net122),
    .B1(net34),
    .C1(_2413_),
    .D1(_2414_),
    .X(_2415_));
 sky130_fd_sc_hd__a22o_2 _4806_ (.A1(net607),
    .A2(net181),
    .B1(net150),
    .B2(_2415_),
    .X(_0614_));
 sky130_fd_sc_hd__a22o_2 _4807_ (.A1(\r_scratch[21] ),
    .A2(net135),
    .B1(net128),
    .B2(\r_sample_period[21] ),
    .X(_2416_));
 sky130_fd_sc_hd__a22o_2 _4808_ (.A1(\r_i2c_cfg[21] ),
    .A2(net132),
    .B1(net118),
    .B2(\r_error_cnt[21] ),
    .X(_2417_));
 sky130_fd_sc_hd__a2111o_2 _4809_ (.A1(\r_sample_cnt[21] ),
    .A2(net122),
    .B1(net34),
    .C1(_2416_),
    .D1(_2417_),
    .X(_2418_));
 sky130_fd_sc_hd__a22o_2 _4810_ (.A1(net640),
    .A2(net180),
    .B1(net149),
    .B2(_2418_),
    .X(_0615_));
 sky130_fd_sc_hd__a22o_2 _4811_ (.A1(\r_scratch[22] ),
    .A2(net135),
    .B1(net132),
    .B2(\r_i2c_cfg[22] ),
    .X(_2419_));
 sky130_fd_sc_hd__a221o_2 _4812_ (.A1(\r_sample_period[22] ),
    .A2(net127),
    .B1(net118),
    .B2(\r_error_cnt[22] ),
    .C1(_2419_),
    .X(_2420_));
 sky130_fd_sc_hd__a211o_2 _4813_ (.A1(\r_sample_cnt[22] ),
    .A2(net122),
    .B1(_2398_),
    .C1(_2420_),
    .X(_2421_));
 sky130_fd_sc_hd__a22o_2 _4814_ (.A1(net606),
    .A2(net184),
    .B1(net150),
    .B2(_2421_),
    .X(_0616_));
 sky130_fd_sc_hd__a22o_2 _4815_ (.A1(\r_scratch[23] ),
    .A2(net135),
    .B1(net118),
    .B2(\r_error_cnt[23] ),
    .X(_2422_));
 sky130_fd_sc_hd__a22o_2 _4816_ (.A1(\r_sample_period[23] ),
    .A2(net127),
    .B1(net122),
    .B2(\r_sample_cnt[23] ),
    .X(_2423_));
 sky130_fd_sc_hd__a2111o_2 _4817_ (.A1(\r_i2c_cfg[23] ),
    .A2(net132),
    .B1(net34),
    .C1(_2422_),
    .D1(_2423_),
    .X(_2424_));
 sky130_fd_sc_hd__a22o_2 _4818_ (.A1(net651),
    .A2(net180),
    .B1(net149),
    .B2(_2424_),
    .X(_0617_));
 sky130_fd_sc_hd__a22o_2 _4819_ (.A1(\r_i2c_cfg[24] ),
    .A2(net132),
    .B1(net127),
    .B2(\r_sample_period[24] ),
    .X(_2425_));
 sky130_fd_sc_hd__a221o_2 _4820_ (.A1(\r_sample_cnt[24] ),
    .A2(net122),
    .B1(net118),
    .B2(\r_error_cnt[24] ),
    .C1(_2425_),
    .X(_2426_));
 sky130_fd_sc_hd__a211o_2 _4821_ (.A1(\r_scratch[24] ),
    .A2(net136),
    .B1(_2398_),
    .C1(_2426_),
    .X(_2427_));
 sky130_fd_sc_hd__a22o_2 _4822_ (.A1(net654),
    .A2(net180),
    .B1(net149),
    .B2(_2427_),
    .X(_0618_));
 sky130_fd_sc_hd__a22o_2 _4823_ (.A1(\r_scratch[25] ),
    .A2(net135),
    .B1(net132),
    .B2(\r_i2c_cfg[25] ),
    .X(_2428_));
 sky130_fd_sc_hd__a221o_2 _4824_ (.A1(\r_sample_period[25] ),
    .A2(net127),
    .B1(net122),
    .B2(\r_sample_cnt[25] ),
    .C1(_2428_),
    .X(_2429_));
 sky130_fd_sc_hd__a211o_2 _4825_ (.A1(\r_error_cnt[25] ),
    .A2(net118),
    .B1(_2398_),
    .C1(_2429_),
    .X(_2430_));
 sky130_fd_sc_hd__a22o_2 _4826_ (.A1(net641),
    .A2(net181),
    .B1(net150),
    .B2(_2430_),
    .X(_0619_));
 sky130_fd_sc_hd__a22o_2 _4827_ (.A1(\r_scratch[26] ),
    .A2(net135),
    .B1(net127),
    .B2(\r_sample_period[26] ),
    .X(_2431_));
 sky130_fd_sc_hd__a22o_2 _4828_ (.A1(\r_sample_cnt[26] ),
    .A2(net122),
    .B1(net118),
    .B2(\r_error_cnt[26] ),
    .X(_2432_));
 sky130_fd_sc_hd__a2111o_2 _4829_ (.A1(\r_i2c_cfg[26] ),
    .A2(net133),
    .B1(net34),
    .C1(_2431_),
    .D1(_2432_),
    .X(_2433_));
 sky130_fd_sc_hd__a22o_2 _4830_ (.A1(net620),
    .A2(net180),
    .B1(net149),
    .B2(_2433_),
    .X(_0620_));
 sky130_fd_sc_hd__a22o_2 _4831_ (.A1(\r_sample_period[27] ),
    .A2(net127),
    .B1(net122),
    .B2(\r_sample_cnt[27] ),
    .X(_2434_));
 sky130_fd_sc_hd__a221o_2 _4832_ (.A1(\r_scratch[27] ),
    .A2(net135),
    .B1(net118),
    .B2(\r_error_cnt[27] ),
    .C1(net34),
    .X(_2435_));
 sky130_fd_sc_hd__a211o_2 _4833_ (.A1(\r_i2c_cfg[27] ),
    .A2(net133),
    .B1(_2434_),
    .C1(_2435_),
    .X(_2436_));
 sky130_fd_sc_hd__a22o_2 _4834_ (.A1(net645),
    .A2(net180),
    .B1(net149),
    .B2(_2436_),
    .X(_0621_));
 sky130_fd_sc_hd__a22o_2 _4835_ (.A1(\r_sample_period[28] ),
    .A2(net127),
    .B1(net124),
    .B2(\r_sample_cnt[28] ),
    .X(_2437_));
 sky130_fd_sc_hd__a221o_2 _4836_ (.A1(\r_scratch[28] ),
    .A2(net135),
    .B1(net120),
    .B2(\r_error_cnt[28] ),
    .C1(net34),
    .X(_2438_));
 sky130_fd_sc_hd__a211o_2 _4837_ (.A1(\r_i2c_cfg[28] ),
    .A2(net133),
    .B1(_2437_),
    .C1(_2438_),
    .X(_2439_));
 sky130_fd_sc_hd__a22o_2 _4838_ (.A1(net659),
    .A2(net181),
    .B1(net150),
    .B2(_2439_),
    .X(_0622_));
 sky130_fd_sc_hd__a22o_2 _4839_ (.A1(\r_scratch[29] ),
    .A2(net135),
    .B1(net133),
    .B2(\r_i2c_cfg[29] ),
    .X(_2440_));
 sky130_fd_sc_hd__a221o_2 _4840_ (.A1(\r_sample_period[29] ),
    .A2(net127),
    .B1(net120),
    .B2(\r_error_cnt[29] ),
    .C1(net34),
    .X(_2441_));
 sky130_fd_sc_hd__a211o_2 _4841_ (.A1(\r_sample_cnt[29] ),
    .A2(net124),
    .B1(_2440_),
    .C1(_2441_),
    .X(_2442_));
 sky130_fd_sc_hd__a22o_2 _4842_ (.A1(net614),
    .A2(net180),
    .B1(net149),
    .B2(_2442_),
    .X(_0623_));
 sky130_fd_sc_hd__a22o_2 _4843_ (.A1(\r_i2c_cfg[30] ),
    .A2(net133),
    .B1(net128),
    .B2(\r_sample_period[30] ),
    .X(_2443_));
 sky130_fd_sc_hd__a221o_2 _4844_ (.A1(\r_sample_cnt[30] ),
    .A2(net124),
    .B1(net120),
    .B2(\r_error_cnt[30] ),
    .C1(_2443_),
    .X(_2444_));
 sky130_fd_sc_hd__a211o_2 _4845_ (.A1(net978),
    .A2(net136),
    .B1(_2398_),
    .C1(_2444_),
    .X(_2445_));
 sky130_fd_sc_hd__a22o_2 _4846_ (.A1(net643),
    .A2(net184),
    .B1(net150),
    .B2(_2445_),
    .X(_0624_));
 sky130_fd_sc_hd__a22o_2 _4847_ (.A1(\r_scratch[31] ),
    .A2(net136),
    .B1(net133),
    .B2(\r_i2c_cfg[31] ),
    .X(_2446_));
 sky130_fd_sc_hd__a221o_2 _4848_ (.A1(\r_sample_period[31] ),
    .A2(net128),
    .B1(net120),
    .B2(\r_error_cnt[31] ),
    .C1(net34),
    .X(_2447_));
 sky130_fd_sc_hd__a211o_2 _4849_ (.A1(\r_sample_cnt[31] ),
    .A2(net124),
    .B1(_2446_),
    .C1(_2447_),
    .X(_2448_));
 sky130_fd_sc_hd__a22o_2 _4850_ (.A1(net598),
    .A2(net180),
    .B1(net149),
    .B2(_2448_),
    .X(_0625_));
 sky130_fd_sc_hd__nand2b_2 _4851_ (.A_N(\resp_st[3] ),
    .B(\resp_st[0] ),
    .Y(_2449_));
 sky130_fd_sc_hd__a21o_2 _4852_ (.A1(_0903_),
    .A2(_2449_),
    .B1(_0127_),
    .X(_2450_));
 sky130_fd_sc_hd__nor2_2 _4853_ (.A(_0903_),
    .B(_0904_),
    .Y(_2451_));
 sky130_fd_sc_hd__mux2_1 _4854_ (.A0(_2451_),
    .A1(_2450_),
    .S(net203),
    .X(_0626_));
 sky130_fd_sc_hd__a21o_2 _4855_ (.A1(_0901_),
    .A2(_2451_),
    .B1(_2450_),
    .X(_2452_));
 sky130_fd_sc_hd__a21o_2 _4856_ (.A1(net204),
    .A2(_2451_),
    .B1(net934),
    .X(_2453_));
 sky130_fd_sc_hd__and2_2 _4857_ (.A(_2452_),
    .B(_2453_),
    .X(_0627_));
 sky130_fd_sc_hd__and2_2 _4858_ (.A(net819),
    .B(_2452_),
    .X(_0628_));
 sky130_fd_sc_hd__nand2_2 _4859_ (.A(\br_state[0] ),
    .B(rx_valid),
    .Y(_2454_));
 sky130_fd_sc_hd__o211a_2 _4860_ (.A1(\br_state[1] ),
    .A2(\u_rx.data[7] ),
    .B1(_0824_),
    .C1(rx_valid),
    .X(_2455_));
 sky130_fd_sc_hd__o21a_2 _4861_ (.A1(\br_state[0] ),
    .A2(_2455_),
    .B1(_2454_),
    .X(_0629_));
 sky130_fd_sc_hd__xnor2_2 _4862_ (.A(net600),
    .B(_2454_),
    .Y(_0630_));
 sky130_fd_sc_hd__a21o_2 _4863_ (.A1(\br_state[0] ),
    .A2(rx_valid),
    .B1(_2455_),
    .X(_2456_));
 sky130_fd_sc_hd__nand2_2 _4864_ (.A(\br_state[1] ),
    .B(\br_state[0] ),
    .Y(_2457_));
 sky130_fd_sc_hd__xnor2_2 _4865_ (.A(\br_state[2] ),
    .B(_2457_),
    .Y(_2458_));
 sky130_fd_sc_hd__a22o_2 _4866_ (.A1(\br_state[2] ),
    .A2(_0728_),
    .B1(_2456_),
    .B2(_2458_),
    .X(_0631_));
 sky130_fd_sc_hd__or3_2 _4867_ (.A(\br_state[2] ),
    .B(\br_state[1] ),
    .C(_2454_),
    .X(_2459_));
 sky130_fd_sc_hd__mux2_1 _4868_ (.A0(net611),
    .A1(net432),
    .S(_2459_),
    .X(_0632_));
 sky130_fd_sc_hd__mux2_1 _4869_ (.A0(net597),
    .A1(net574),
    .S(_2459_),
    .X(_0633_));
 sky130_fd_sc_hd__mux2_1 _4870_ (.A0(net648),
    .A1(net601),
    .S(_2459_),
    .X(_0634_));
 sky130_fd_sc_hd__mux2_1 _4871_ (.A0(net593),
    .A1(net568),
    .S(_2459_),
    .X(_0635_));
 sky130_fd_sc_hd__mux2_1 _4872_ (.A0(net562),
    .A1(net547),
    .S(_2459_),
    .X(_0636_));
 sky130_fd_sc_hd__mux2_1 _4873_ (.A0(net502),
    .A1(net520),
    .S(_2459_),
    .X(_0637_));
 sky130_fd_sc_hd__mux2_1 _4874_ (.A0(\u_rx.data[6] ),
    .A1(net588),
    .S(_2459_),
    .X(_0638_));
 sky130_fd_sc_hd__mux2_1 _4875_ (.A0(net512),
    .A1(net419),
    .S(_2459_),
    .X(_0639_));
 sky130_fd_sc_hd__or4b_2 _4876_ (.A(\br_state[2] ),
    .B(\br_state[0] ),
    .C(_0728_),
    .D_N(\br_state[1] ),
    .X(_2460_));
 sky130_fd_sc_hd__mux2_1 _4877_ (.A0(\rx_data[0] ),
    .A1(net492),
    .S(_2460_),
    .X(_0640_));
 sky130_fd_sc_hd__mux2_1 _4878_ (.A0(net538),
    .A1(net386),
    .S(_2460_),
    .X(_0641_));
 sky130_fd_sc_hd__mux2_1 _4879_ (.A0(net490),
    .A1(net423),
    .S(_2460_),
    .X(_0642_));
 sky130_fd_sc_hd__mux2_1 _4880_ (.A0(net563),
    .A1(net498),
    .S(_2460_),
    .X(_0643_));
 sky130_fd_sc_hd__mux2_1 _4881_ (.A0(net562),
    .A1(net605),
    .S(_2460_),
    .X(_0644_));
 sky130_fd_sc_hd__mux2_1 _4882_ (.A0(net502),
    .A1(net480),
    .S(_2460_),
    .X(_0645_));
 sky130_fd_sc_hd__mux2_1 _4883_ (.A0(net662),
    .A1(net615),
    .S(_2460_),
    .X(_0646_));
 sky130_fd_sc_hd__mux2_1 _4884_ (.A0(net649),
    .A1(net610),
    .S(_2460_),
    .X(_0647_));
 sky130_fd_sc_hd__nor3_4 _4885_ (.A(\br_state[2] ),
    .B(_0728_),
    .C(_2457_),
    .Y(_2461_));
 sky130_fd_sc_hd__mux2_1 _4886_ (.A0(net484),
    .A1(\rx_data[0] ),
    .S(net113),
    .X(_0648_));
 sky130_fd_sc_hd__mux2_1 _4887_ (.A0(net494),
    .A1(\rx_data[1] ),
    .S(net113),
    .X(_0649_));
 sky130_fd_sc_hd__mux2_1 _4888_ (.A0(net479),
    .A1(net648),
    .S(net113),
    .X(_0650_));
 sky130_fd_sc_hd__mux2_1 _4889_ (.A0(net467),
    .A1(\u_rx.data[3] ),
    .S(net113),
    .X(_0651_));
 sky130_fd_sc_hd__mux2_1 _4890_ (.A0(net426),
    .A1(net514),
    .S(net113),
    .X(_0652_));
 sky130_fd_sc_hd__mux2_1 _4891_ (.A0(net421),
    .A1(net428),
    .S(net113),
    .X(_0653_));
 sky130_fd_sc_hd__mux2_1 _4892_ (.A0(net564),
    .A1(net592),
    .S(net113),
    .X(_0654_));
 sky130_fd_sc_hd__mux2_1 _4893_ (.A0(net420),
    .A1(net512),
    .S(_2461_),
    .X(_0655_));
 sky130_fd_sc_hd__mux2_1 _4894_ (.A0(\wr_data[0] ),
    .A1(net432),
    .S(net175),
    .X(_0656_));
 sky130_fd_sc_hd__mux2_1 _4895_ (.A0(\wr_data[1] ),
    .A1(net574),
    .S(net175),
    .X(_0657_));
 sky130_fd_sc_hd__mux2_1 _4896_ (.A0(\wr_data[2] ),
    .A1(net601),
    .S(net175),
    .X(_0658_));
 sky130_fd_sc_hd__mux2_1 _4897_ (.A0(\wr_data[3] ),
    .A1(net568),
    .S(net175),
    .X(_0659_));
 sky130_fd_sc_hd__mux2_1 _4898_ (.A0(\wr_data[4] ),
    .A1(net547),
    .S(net175),
    .X(_0660_));
 sky130_fd_sc_hd__mux2_1 _4899_ (.A0(\wr_data[5] ),
    .A1(net520),
    .S(net175),
    .X(_0661_));
 sky130_fd_sc_hd__mux2_1 _4900_ (.A0(\wr_data[6] ),
    .A1(net588),
    .S(net175),
    .X(_0662_));
 sky130_fd_sc_hd__mux2_1 _4901_ (.A0(\wr_data[7] ),
    .A1(net419),
    .S(net172),
    .X(_0663_));
 sky130_fd_sc_hd__mux2_1 _4902_ (.A0(\wr_data[8] ),
    .A1(net492),
    .S(net171),
    .X(_0664_));
 sky130_fd_sc_hd__mux2_1 _4903_ (.A0(net979),
    .A1(net386),
    .S(net173),
    .X(_0665_));
 sky130_fd_sc_hd__mux2_1 _4904_ (.A0(net975),
    .A1(net423),
    .S(net173),
    .X(_0666_));
 sky130_fd_sc_hd__mux2_1 _4905_ (.A0(net972),
    .A1(net498),
    .S(net173),
    .X(_0667_));
 sky130_fd_sc_hd__mux2_1 _4906_ (.A0(net971),
    .A1(net605),
    .S(net173),
    .X(_0668_));
 sky130_fd_sc_hd__mux2_1 _4907_ (.A0(net976),
    .A1(net480),
    .S(net173),
    .X(_0669_));
 sky130_fd_sc_hd__mux2_1 _4908_ (.A0(net977),
    .A1(net615),
    .S(net173),
    .X(_0670_));
 sky130_fd_sc_hd__mux2_1 _4909_ (.A0(net974),
    .A1(net610),
    .S(net170),
    .X(_0671_));
 sky130_fd_sc_hd__mux2_1 _4910_ (.A0(\wr_data[16] ),
    .A1(net484),
    .S(net170),
    .X(_0672_));
 sky130_fd_sc_hd__mux2_1 _4911_ (.A0(\wr_data[17] ),
    .A1(net494),
    .S(net170),
    .X(_0673_));
 sky130_fd_sc_hd__mux2_1 _4912_ (.A0(net550),
    .A1(net479),
    .S(net169),
    .X(_0674_));
 sky130_fd_sc_hd__mux2_1 _4913_ (.A0(net496),
    .A1(net467),
    .S(net170),
    .X(_0675_));
 sky130_fd_sc_hd__mux2_1 _4914_ (.A0(\wr_data[20] ),
    .A1(net426),
    .S(net169),
    .X(_0676_));
 sky130_fd_sc_hd__mux2_1 _4915_ (.A0(\wr_data[21] ),
    .A1(net421),
    .S(net169),
    .X(_0677_));
 sky130_fd_sc_hd__mux2_1 _4916_ (.A0(\wr_data[22] ),
    .A1(net564),
    .S(net169),
    .X(_0678_));
 sky130_fd_sc_hd__mux2_1 _4917_ (.A0(\wr_data[23] ),
    .A1(net420),
    .S(net170),
    .X(_0679_));
 sky130_fd_sc_hd__mux2_1 _4918_ (.A0(\wr_data[24] ),
    .A1(net611),
    .S(net170),
    .X(_0680_));
 sky130_fd_sc_hd__mux2_1 _4919_ (.A0(\wr_data[25] ),
    .A1(net538),
    .S(net169),
    .X(_0681_));
 sky130_fd_sc_hd__mux2_1 _4920_ (.A0(net801),
    .A1(net490),
    .S(net169),
    .X(_0682_));
 sky130_fd_sc_hd__mux2_1 _4921_ (.A0(net865),
    .A1(net563),
    .S(net168),
    .X(_0683_));
 sky130_fd_sc_hd__mux2_1 _4922_ (.A0(\wr_data[28] ),
    .A1(net514),
    .S(net169),
    .X(_0684_));
 sky130_fd_sc_hd__mux2_1 _4923_ (.A0(net921),
    .A1(net428),
    .S(net169),
    .X(_0685_));
 sky130_fd_sc_hd__mux2_1 _4924_ (.A0(\wr_data[30] ),
    .A1(net592),
    .S(net169),
    .X(_0686_));
 sky130_fd_sc_hd__mux2_1 _4925_ (.A0(\wr_data[31] ),
    .A1(net512),
    .S(net170),
    .X(_0687_));
 sky130_fd_sc_hd__dfstp_2 _4926_ (.CLK(clknet_leaf_37_clk),
    .D(net710),
    .SET_B(net331),
    .Q(\u_tx.shreg[0] ));
 sky130_fd_sc_hd__dfstp_2 _4927_ (.CLK(clknet_leaf_36_clk),
    .D(_0143_),
    .SET_B(net331),
    .Q(\u_tx.shreg[1] ));
 sky130_fd_sc_hd__dfstp_2 _4928_ (.CLK(clknet_leaf_36_clk),
    .D(_0144_),
    .SET_B(net330),
    .Q(\u_tx.shreg[2] ));
 sky130_fd_sc_hd__dfstp_2 _4929_ (.CLK(clknet_leaf_36_clk),
    .D(_0145_),
    .SET_B(net330),
    .Q(\u_tx.shreg[3] ));
 sky130_fd_sc_hd__dfstp_2 _4930_ (.CLK(clknet_leaf_36_clk),
    .D(_0146_),
    .SET_B(net330),
    .Q(\u_tx.shreg[4] ));
 sky130_fd_sc_hd__dfstp_2 _4931_ (.CLK(clknet_leaf_36_clk),
    .D(_0147_),
    .SET_B(net331),
    .Q(\u_tx.shreg[5] ));
 sky130_fd_sc_hd__dfstp_2 _4932_ (.CLK(clknet_leaf_37_clk),
    .D(_0148_),
    .SET_B(net331),
    .Q(\u_tx.shreg[6] ));
 sky130_fd_sc_hd__dfstp_2 _4933_ (.CLK(clknet_leaf_36_clk),
    .D(_0149_),
    .SET_B(net331),
    .Q(\u_tx.shreg[7] ));
 sky130_fd_sc_hd__dfstp_2 _4934_ (.CLK(clknet_leaf_37_clk),
    .D(_0150_),
    .SET_B(net331),
    .Q(\u_tx.shreg[8] ));
 sky130_fd_sc_hd__dfrtp_2 _4935_ (.CLK(clknet_leaf_44_clk),
    .D(_0151_),
    .RESET_B(net336),
    .Q(\r_temp_raw[4] ));
 sky130_fd_sc_hd__dfrtp_2 _4936_ (.CLK(clknet_leaf_44_clk),
    .D(_0152_),
    .RESET_B(net344),
    .Q(\r_temp_raw[5] ));
 sky130_fd_sc_hd__dfrtp_2 _4937_ (.CLK(clknet_leaf_44_clk),
    .D(net676),
    .RESET_B(net345),
    .Q(\r_temp_raw[6] ));
 sky130_fd_sc_hd__dfrtp_2 _4938_ (.CLK(clknet_leaf_44_clk),
    .D(_0154_),
    .RESET_B(net344),
    .Q(\r_temp_raw[7] ));
 sky130_fd_sc_hd__dfrtp_2 _4939_ (.CLK(clknet_leaf_44_clk),
    .D(_0155_),
    .RESET_B(net345),
    .Q(\r_temp_raw[8] ));
 sky130_fd_sc_hd__dfrtp_2 _4940_ (.CLK(clknet_leaf_65_clk),
    .D(_0156_),
    .RESET_B(net296),
    .Q(\r_temp_raw[9] ));
 sky130_fd_sc_hd__dfrtp_2 _4941_ (.CLK(clknet_leaf_44_clk),
    .D(_0157_),
    .RESET_B(net344),
    .Q(\r_temp_raw[10] ));
 sky130_fd_sc_hd__dfrtp_2 _4942_ (.CLK(clknet_leaf_65_clk),
    .D(_0158_),
    .RESET_B(net298),
    .Q(\r_temp_raw[11] ));
 sky130_fd_sc_hd__dfrtp_2 _4943_ (.CLK(clknet_leaf_64_clk),
    .D(_0159_),
    .RESET_B(net310),
    .Q(\r_temp_raw[12] ));
 sky130_fd_sc_hd__dfrtp_2 _4944_ (.CLK(clknet_leaf_63_clk),
    .D(_0160_),
    .RESET_B(net291),
    .Q(\r_temp_raw[13] ));
 sky130_fd_sc_hd__dfrtp_2 _4945_ (.CLK(clknet_leaf_63_clk),
    .D(_0161_),
    .RESET_B(net291),
    .Q(\r_temp_raw[14] ));
 sky130_fd_sc_hd__dfrtp_2 _4946_ (.CLK(clknet_leaf_59_clk),
    .D(_0162_),
    .RESET_B(net293),
    .Q(\r_temp_raw[15] ));
 sky130_fd_sc_hd__dfrtp_2 _4947_ (.CLK(clknet_leaf_10_clk),
    .D(_0163_),
    .RESET_B(net249),
    .Q(\r_ctrl[0] ));
 sky130_fd_sc_hd__dfrtp_2 _4948_ (.CLK(clknet_leaf_10_clk),
    .D(_0164_),
    .RESET_B(net249),
    .Q(\r_ctrl[3] ));
 sky130_fd_sc_hd__dfstp_2 _4949_ (.CLK(clknet_leaf_66_clk),
    .D(_0165_),
    .SET_B(net249),
    .Q(\r_ctrl[4] ));
 sky130_fd_sc_hd__dfstp_2 _4950_ (.CLK(clknet_leaf_66_clk),
    .D(_0166_),
    .SET_B(net250),
    .Q(\r_ctrl[5] ));
 sky130_fd_sc_hd__dfstp_2 _4951_ (.CLK(clknet_leaf_66_clk),
    .D(_0167_),
    .SET_B(net250),
    .Q(\r_ctrl[9] ));
 sky130_fd_sc_hd__dfrtp_2 _4952_ (.CLK(clknet_leaf_29_clk),
    .D(_0168_),
    .RESET_B(net317),
    .Q(\r_i2c_cfg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _4953_ (.CLK(clknet_leaf_28_clk),
    .D(_0169_),
    .RESET_B(net276),
    .Q(\r_i2c_cfg[1] ));
 sky130_fd_sc_hd__dfrtp_2 _4954_ (.CLK(clknet_leaf_31_clk),
    .D(_0170_),
    .RESET_B(net317),
    .Q(\r_i2c_cfg[2] ));
 sky130_fd_sc_hd__dfstp_2 _4955_ (.CLK(clknet_leaf_29_clk),
    .D(_0171_),
    .SET_B(net274),
    .Q(\r_i2c_cfg[3] ));
 sky130_fd_sc_hd__dfrtp_2 _4956_ (.CLK(clknet_leaf_30_clk),
    .D(_0172_),
    .RESET_B(net318),
    .Q(\r_i2c_cfg[4] ));
 sky130_fd_sc_hd__dfrtp_2 _4957_ (.CLK(clknet_leaf_30_clk),
    .D(_0173_),
    .RESET_B(net318),
    .Q(\r_i2c_cfg[5] ));
 sky130_fd_sc_hd__dfstp_2 _4958_ (.CLK(clknet_leaf_10_clk),
    .D(net920),
    .SET_B(net275),
    .Q(\r_i2c_cfg[6] ));
 sky130_fd_sc_hd__dfrtp_2 _4959_ (.CLK(clknet_leaf_6_clk),
    .D(_0175_),
    .RESET_B(net226),
    .Q(\r_i2c_cfg[16] ));
 sky130_fd_sc_hd__dfstp_2 _4960_ (.CLK(clknet_leaf_6_clk),
    .D(_0176_),
    .SET_B(net226),
    .Q(\r_i2c_cfg[17] ));
 sky130_fd_sc_hd__dfrtp_2 _4961_ (.CLK(clknet_leaf_5_clk),
    .D(_0177_),
    .RESET_B(net226),
    .Q(\r_i2c_cfg[18] ));
 sky130_fd_sc_hd__dfrtp_2 _4962_ (.CLK(clknet_leaf_13_clk),
    .D(_0178_),
    .RESET_B(net259),
    .Q(\r_i2c_cfg[19] ));
 sky130_fd_sc_hd__dfrtp_2 _4963_ (.CLK(clknet_leaf_14_clk),
    .D(_0179_),
    .RESET_B(net259),
    .Q(\r_i2c_cfg[20] ));
 sky130_fd_sc_hd__dfrtp_2 _4964_ (.CLK(clknet_leaf_13_clk),
    .D(net771),
    .RESET_B(net259),
    .Q(\r_i2c_cfg[21] ));
 sky130_fd_sc_hd__dfrtp_2 _4965_ (.CLK(clknet_leaf_13_clk),
    .D(net806),
    .RESET_B(net258),
    .Q(\r_i2c_cfg[22] ));
 sky130_fd_sc_hd__dfrtp_2 _4966_ (.CLK(clknet_leaf_12_clk),
    .D(net763),
    .RESET_B(net261),
    .Q(\r_i2c_cfg[23] ));
 sky130_fd_sc_hd__dfrtp_2 _4967_ (.CLK(clknet_leaf_17_clk),
    .D(net716),
    .RESET_B(net255),
    .Q(\r_i2c_cfg[24] ));
 sky130_fd_sc_hd__dfrtp_2 _4968_ (.CLK(clknet_leaf_16_clk),
    .D(net695),
    .RESET_B(net255),
    .Q(\r_i2c_cfg[25] ));
 sky130_fd_sc_hd__dfstp_2 _4969_ (.CLK(clknet_leaf_17_clk),
    .D(net802),
    .SET_B(net255),
    .Q(\r_i2c_cfg[26] ));
 sky130_fd_sc_hd__dfrtp_2 _4970_ (.CLK(clknet_leaf_17_clk),
    .D(_0186_),
    .RESET_B(net261),
    .Q(\r_i2c_cfg[27] ));
 sky130_fd_sc_hd__dfrtp_2 _4971_ (.CLK(clknet_leaf_16_clk),
    .D(net751),
    .RESET_B(net255),
    .Q(\r_i2c_cfg[28] ));
 sky130_fd_sc_hd__dfstp_2 _4972_ (.CLK(clknet_leaf_17_clk),
    .D(net839),
    .SET_B(net255),
    .Q(\r_i2c_cfg[29] ));
 sky130_fd_sc_hd__dfstp_2 _4973_ (.CLK(clknet_leaf_16_clk),
    .D(net834),
    .SET_B(net257),
    .Q(\r_i2c_cfg[30] ));
 sky130_fd_sc_hd__dfrtp_2 _4974_ (.CLK(clknet_leaf_6_clk),
    .D(_0190_),
    .RESET_B(net226),
    .Q(\r_i2c_cfg[31] ));
 sky130_fd_sc_hd__dfrtp_2 _4975_ (.CLK(clknet_leaf_49_clk),
    .D(_0191_),
    .RESET_B(net318),
    .Q(\hyst_q[4] ));
 sky130_fd_sc_hd__dfrtp_2 _4976_ (.CLK(clknet_leaf_50_clk),
    .D(_0192_),
    .RESET_B(net318),
    .Q(\hyst_q[5] ));
 sky130_fd_sc_hd__dfrtp_2 _4977_ (.CLK(clknet_leaf_50_clk),
    .D(_0193_),
    .RESET_B(net296),
    .Q(\hyst_q[6] ));
 sky130_fd_sc_hd__dfstp_2 _4978_ (.CLK(clknet_leaf_65_clk),
    .D(_0194_),
    .SET_B(net298),
    .Q(\hyst_q[7] ));
 sky130_fd_sc_hd__dfrtp_2 _4979_ (.CLK(clknet_leaf_50_clk),
    .D(_0195_),
    .RESET_B(net296),
    .Q(\hyst_q[8] ));
 sky130_fd_sc_hd__dfrtp_2 _4980_ (.CLK(clknet_leaf_50_clk),
    .D(_0196_),
    .RESET_B(net296),
    .Q(\hyst_q[9] ));
 sky130_fd_sc_hd__dfrtp_2 _4981_ (.CLK(clknet_leaf_50_clk),
    .D(_0197_),
    .RESET_B(net296),
    .Q(\hyst_q[10] ));
 sky130_fd_sc_hd__dfrtp_2 _4982_ (.CLK(clknet_leaf_63_clk),
    .D(_0198_),
    .RESET_B(net293),
    .Q(\hyst_q[11] ));
 sky130_fd_sc_hd__dfstp_2 _4983_ (.CLK(clknet_leaf_65_clk),
    .D(_0199_),
    .SET_B(net298),
    .Q(\r_alarm_cfg[8] ));
 sky130_fd_sc_hd__dfstp_2 _4984_ (.CLK(clknet_leaf_65_clk),
    .D(_0200_),
    .SET_B(net298),
    .Q(\r_alarm_cfg[9] ));
 sky130_fd_sc_hd__dfrtp_2 _4985_ (.CLK(clknet_leaf_62_clk),
    .D(_0201_),
    .RESET_B(net288),
    .Q(\r_alarm_cfg[10] ));
 sky130_fd_sc_hd__dfrtp_2 _4986_ (.CLK(clknet_leaf_71_clk),
    .D(_0202_),
    .RESET_B(net288),
    .Q(\r_alarm_cfg[11] ));
 sky130_fd_sc_hd__dfrtp_2 _4987_ (.CLK(clknet_leaf_71_clk),
    .D(_0203_),
    .RESET_B(net288),
    .Q(\r_alarm_cfg[12] ));
 sky130_fd_sc_hd__dfrtp_2 _4988_ (.CLK(clknet_leaf_61_clk),
    .D(_0204_),
    .RESET_B(net288),
    .Q(\r_alarm_cfg[13] ));
 sky130_fd_sc_hd__dfrtp_2 _4989_ (.CLK(clknet_leaf_62_clk),
    .D(_0205_),
    .RESET_B(net288),
    .Q(\r_alarm_cfg[14] ));
 sky130_fd_sc_hd__dfrtp_2 _4990_ (.CLK(clknet_leaf_71_clk),
    .D(_0206_),
    .RESET_B(net238),
    .Q(\r_alarm_cfg[15] ));
 sky130_fd_sc_hd__dfrtp_2 _4991_ (.CLK(clknet_leaf_75_clk),
    .D(net546),
    .RESET_B(net233),
    .Q(\wr_addr[2] ));
 sky130_fd_sc_hd__dfrtp_2 _4992_ (.CLK(clknet_leaf_75_clk),
    .D(net560),
    .RESET_B(net233),
    .Q(\wr_addr[3] ));
 sky130_fd_sc_hd__dfrtp_2 _4993_ (.CLK(clknet_leaf_75_clk),
    .D(_0209_),
    .RESET_B(net234),
    .Q(\wr_addr[4] ));
 sky130_fd_sc_hd__dfrtp_2 _4994_ (.CLK(clknet_leaf_75_clk),
    .D(net388),
    .RESET_B(net234),
    .Q(\wr_addr[5] ));
 sky130_fd_sc_hd__dfrtp_2 _4995_ (.CLK(clknet_leaf_74_clk),
    .D(net577),
    .RESET_B(net231),
    .Q(\wr_addr[6] ));
 sky130_fd_sc_hd__dfrtp_2 _4996_ (.CLK(clknet_leaf_74_clk),
    .D(net535),
    .RESET_B(net234),
    .Q(\wr_addr[7] ));
 sky130_fd_sc_hd__dfrtp_2 _4997_ (.CLK(clknet_leaf_74_clk),
    .D(net509),
    .RESET_B(net231),
    .Q(\wr_addr[8] ));
 sky130_fd_sc_hd__dfrtp_2 _4998_ (.CLK(clknet_leaf_69_clk),
    .D(_0214_),
    .RESET_B(net236),
    .Q(\rd_addr[2] ));
 sky130_fd_sc_hd__dfrtp_2 _4999_ (.CLK(clknet_leaf_69_clk),
    .D(_0215_),
    .RESET_B(net236),
    .Q(\rd_addr[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5000_ (.CLK(clknet_leaf_70_clk),
    .D(_0216_),
    .RESET_B(net237),
    .Q(\rd_addr[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5001_ (.CLK(clknet_leaf_70_clk),
    .D(_0217_),
    .RESET_B(net238),
    .Q(\rd_addr[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5002_ (.CLK(clknet_leaf_70_clk),
    .D(_0218_),
    .RESET_B(net237),
    .Q(\rd_addr[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5003_ (.CLK(clknet_leaf_70_clk),
    .D(_0219_),
    .RESET_B(net238),
    .Q(\rd_addr[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5004_ (.CLK(clknet_leaf_9_clk),
    .D(_0220_),
    .RESET_B(net244),
    .Q(\rd_addr[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5005_ (.CLK(clknet_leaf_75_clk),
    .D(_0221_),
    .RESET_B(net234),
    .Q(\br_addr[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5006_ (.CLK(clknet_leaf_75_clk),
    .D(_0222_),
    .RESET_B(net234),
    .Q(\br_addr[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5007_ (.CLK(clknet_leaf_75_clk),
    .D(net556),
    .RESET_B(net234),
    .Q(\br_addr[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5008_ (.CLK(clknet_leaf_74_clk),
    .D(_0224_),
    .RESET_B(net234),
    .Q(\br_addr[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5009_ (.CLK(clknet_leaf_74_clk),
    .D(_0225_),
    .RESET_B(net231),
    .Q(\br_addr[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5010_ (.CLK(clknet_leaf_74_clk),
    .D(_0226_),
    .RESET_B(net230),
    .Q(\br_addr[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5011_ (.CLK(clknet_leaf_74_clk),
    .D(_0227_),
    .RESET_B(net231),
    .Q(\br_addr[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5012_ (.CLK(clknet_leaf_45_clk),
    .D(net719),
    .RESET_B(net339),
    .Q(\ema_x[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5013_ (.CLK(clknet_leaf_43_clk),
    .D(_0229_),
    .RESET_B(net350),
    .Q(\ema_x[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5014_ (.CLK(clknet_leaf_43_clk),
    .D(_0230_),
    .RESET_B(net350),
    .Q(\ema_x[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5015_ (.CLK(clknet_leaf_43_clk),
    .D(_0231_),
    .RESET_B(net350),
    .Q(\ema_x[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5016_ (.CLK(clknet_leaf_43_clk),
    .D(net466),
    .RESET_B(net350),
    .Q(\ema_x[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5017_ (.CLK(clknet_leaf_54_clk),
    .D(_0233_),
    .RESET_B(net315),
    .Q(\ema_x[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5018_ (.CLK(clknet_leaf_45_clk),
    .D(_0234_),
    .RESET_B(net350),
    .Q(\ema_x[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5019_ (.CLK(clknet_leaf_55_clk),
    .D(_0235_),
    .RESET_B(net313),
    .Q(\ema_x[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5020_ (.CLK(clknet_leaf_57_clk),
    .D(_0236_),
    .RESET_B(net306),
    .Q(\ema_x[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5021_ (.CLK(clknet_leaf_57_clk),
    .D(_0237_),
    .RESET_B(net306),
    .Q(\ema_x[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5022_ (.CLK(clknet_leaf_57_clk),
    .D(_0238_),
    .RESET_B(net306),
    .Q(\u_ema.x[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5023_ (.CLK(clknet_leaf_58_clk),
    .D(_0239_),
    .RESET_B(net304),
    .Q(\u_ema.x[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5024_ (.CLK(clknet_leaf_60_clk),
    .D(_0240_),
    .RESET_B(net292),
    .Q(net5));
 sky130_fd_sc_hd__dfrtp_2 _5025_ (.CLK(clknet_leaf_72_clk),
    .D(_0241_),
    .RESET_B(net240),
    .Q(\u_alarm.cnt_lo[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5026_ (.CLK(clknet_leaf_61_clk),
    .D(_0242_),
    .RESET_B(net289),
    .Q(\u_alarm.cnt_lo[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5027_ (.CLK(clknet_leaf_72_clk),
    .D(_0243_),
    .RESET_B(net289),
    .Q(\u_alarm.cnt_lo[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5028_ (.CLK(clknet_leaf_72_clk),
    .D(_0244_),
    .RESET_B(net240),
    .Q(\u_alarm.cnt_lo[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5029_ (.CLK(clknet_leaf_72_clk),
    .D(_0245_),
    .RESET_B(net240),
    .Q(\u_alarm.cnt_lo[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5030_ (.CLK(clknet_leaf_61_clk),
    .D(_0246_),
    .RESET_B(net240),
    .Q(\u_alarm.cnt_lo[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5031_ (.CLK(clknet_leaf_61_clk),
    .D(_0247_),
    .RESET_B(net290),
    .Q(\u_alarm.cnt_lo[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5032_ (.CLK(clknet_leaf_61_clk),
    .D(_0248_),
    .RESET_B(net290),
    .Q(\u_alarm.cnt_lo[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5033_ (.CLK(clknet_leaf_59_clk),
    .D(_0249_),
    .RESET_B(net292),
    .Q(net4));
 sky130_fd_sc_hd__dfrtp_2 _5034_ (.CLK(clknet_leaf_61_clk),
    .D(_0250_),
    .RESET_B(net290),
    .Q(\u_alarm.cnt_hi[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5035_ (.CLK(clknet_leaf_60_clk),
    .D(_0251_),
    .RESET_B(net290),
    .Q(\u_alarm.cnt_hi[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5036_ (.CLK(clknet_leaf_60_clk),
    .D(_0252_),
    .RESET_B(net290),
    .Q(\u_alarm.cnt_hi[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5037_ (.CLK(clknet_leaf_60_clk),
    .D(_0253_),
    .RESET_B(net292),
    .Q(\u_alarm.cnt_hi[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5038_ (.CLK(clknet_leaf_60_clk),
    .D(_0254_),
    .RESET_B(net292),
    .Q(\u_alarm.cnt_hi[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5039_ (.CLK(clknet_leaf_60_clk),
    .D(_0255_),
    .RESET_B(net292),
    .Q(\u_alarm.cnt_hi[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5040_ (.CLK(clknet_leaf_60_clk),
    .D(_0256_),
    .RESET_B(net292),
    .Q(\u_alarm.cnt_hi[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5041_ (.CLK(clknet_leaf_60_clk),
    .D(_0257_),
    .RESET_B(net292),
    .Q(\u_alarm.cnt_hi[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5042_ (.CLK(clknet_leaf_52_clk),
    .D(_0258_),
    .RESET_B(net308),
    .Q(ema_primed));
 sky130_fd_sc_hd__dfrtp_2 _5043_ (.CLK(clknet_leaf_43_clk),
    .D(_0259_),
    .RESET_B(net349),
    .Q(\u_ema.acc[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5044_ (.CLK(clknet_leaf_42_clk),
    .D(_0260_),
    .RESET_B(net354),
    .Q(\u_ema.acc[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5045_ (.CLK(clknet_leaf_42_clk),
    .D(_0261_),
    .RESET_B(net354),
    .Q(\u_ema.acc[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5046_ (.CLK(clknet_leaf_42_clk),
    .D(_0262_),
    .RESET_B(net354),
    .Q(\ema_y[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5047_ (.CLK(clknet_leaf_45_clk),
    .D(_0263_),
    .RESET_B(net354),
    .Q(\ema_y[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5048_ (.CLK(clknet_leaf_45_clk),
    .D(_0264_),
    .RESET_B(net339),
    .Q(\ema_y[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5049_ (.CLK(clknet_leaf_45_clk),
    .D(_0265_),
    .RESET_B(net341),
    .Q(\ema_y[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5050_ (.CLK(clknet_leaf_45_clk),
    .D(_0266_),
    .RESET_B(net341),
    .Q(\ema_y[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5051_ (.CLK(clknet_leaf_46_clk),
    .D(_0267_),
    .RESET_B(net340),
    .Q(\ema_y[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5052_ (.CLK(clknet_leaf_46_clk),
    .D(_0268_),
    .RESET_B(net340),
    .Q(\ema_y[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5053_ (.CLK(clknet_leaf_54_clk),
    .D(_0269_),
    .RESET_B(net315),
    .Q(\ema_y[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5054_ (.CLK(clknet_leaf_55_clk),
    .D(_0270_),
    .RESET_B(net313),
    .Q(\ema_y[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5055_ (.CLK(clknet_leaf_55_clk),
    .D(_0271_),
    .RESET_B(net315),
    .Q(\ema_y[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5056_ (.CLK(clknet_leaf_55_clk),
    .D(_0272_),
    .RESET_B(net305),
    .Q(\ema_y[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5057_ (.CLK(clknet_leaf_58_clk),
    .D(_0273_),
    .RESET_B(net306),
    .Q(\ema_y[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5058_ (.CLK(clknet_leaf_58_clk),
    .D(_0274_),
    .RESET_B(net306),
    .Q(\ema_y[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5059_ (.CLK(clknet_leaf_58_clk),
    .D(_0275_),
    .RESET_B(net304),
    .Q(\ema_y[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5060_ (.CLK(clknet_leaf_58_clk),
    .D(_0276_),
    .RESET_B(net306),
    .Q(\ema_y[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5061_ (.CLK(clknet_leaf_58_clk),
    .D(_0277_),
    .RESET_B(net304),
    .Q(\ema_y[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5062_ (.CLK(clknet_leaf_27_clk),
    .D(net453),
    .RESET_B(net282),
    .Q(i2c_err_nack));
 sky130_fd_sc_hd__dfrtp_2 _5063_ (.CLK(clknet_leaf_24_clk),
    .D(_0279_),
    .RESET_B(net278),
    .Q(i2c_err_timeout));
 sky130_fd_sc_hd__dfrtp_2 _5064_ (.CLK(clknet_leaf_43_clk),
    .D(net361),
    .RESET_B(net350),
    .Q(\i2c_temp_word[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5065_ (.CLK(clknet_leaf_43_clk),
    .D(_0281_),
    .RESET_B(net350),
    .Q(\i2c_temp_word[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5066_ (.CLK(clknet_leaf_43_clk),
    .D(net413),
    .RESET_B(net345),
    .Q(\i2c_temp_word[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5067_ (.CLK(clknet_leaf_38_clk),
    .D(_0283_),
    .RESET_B(net344),
    .Q(\i2c_temp_word[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5068_ (.CLK(clknet_leaf_39_clk),
    .D(_0284_),
    .RESET_B(net347),
    .Q(\i2c_temp_word[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5069_ (.CLK(clknet_leaf_35_clk),
    .D(_0285_),
    .RESET_B(net325),
    .Q(\i2c_temp_word[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5070_ (.CLK(clknet_leaf_38_clk),
    .D(net506),
    .RESET_B(net344),
    .Q(\i2c_temp_word[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5071_ (.CLK(clknet_leaf_34_clk),
    .D(_0287_),
    .RESET_B(net325),
    .Q(\i2c_temp_word[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5072_ (.CLK(clknet_leaf_43_clk),
    .D(_0288_),
    .RESET_B(net350),
    .Q(\i2c_temp_word[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5073_ (.CLK(clknet_leaf_43_clk),
    .D(_0289_),
    .RESET_B(net350),
    .Q(\i2c_temp_word[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5074_ (.CLK(clknet_leaf_43_clk),
    .D(_0290_),
    .RESET_B(net345),
    .Q(\i2c_temp_word[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5075_ (.CLK(clknet_leaf_38_clk),
    .D(_0291_),
    .RESET_B(net344),
    .Q(\i2c_temp_word[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5076_ (.CLK(clknet_leaf_35_clk),
    .D(_0292_),
    .RESET_B(net325),
    .Q(\u_i2c.bit_idx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5077_ (.CLK(clknet_leaf_35_clk),
    .D(_0293_),
    .RESET_B(net325),
    .Q(\u_i2c.bit_idx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5078_ (.CLK(clknet_leaf_35_clk),
    .D(_0294_),
    .RESET_B(net327),
    .Q(\u_i2c.bit_idx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5079_ (.CLK(clknet_leaf_36_clk),
    .D(_0295_),
    .RESET_B(net327),
    .Q(\u_i2c.bit_idx[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5080_ (.CLK(clknet_leaf_35_clk),
    .D(_0296_),
    .RESET_B(net326),
    .Q(\u_i2c.rx_byte[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5081_ (.CLK(clknet_leaf_34_clk),
    .D(_0297_),
    .RESET_B(net329),
    .Q(\u_i2c.rx_byte[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5082_ (.CLK(clknet_leaf_35_clk),
    .D(_0298_),
    .RESET_B(net326),
    .Q(\u_i2c.rx_byte[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5083_ (.CLK(clknet_leaf_34_clk),
    .D(_0299_),
    .RESET_B(net327),
    .Q(\u_i2c.rx_byte[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5084_ (.CLK(clknet_leaf_34_clk),
    .D(_0300_),
    .RESET_B(net329),
    .Q(\u_i2c.rx_byte[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5085_ (.CLK(clknet_leaf_33_clk),
    .D(_0301_),
    .RESET_B(net329),
    .Q(\u_i2c.rx_byte[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5086_ (.CLK(clknet_leaf_33_clk),
    .D(_0302_),
    .RESET_B(net329),
    .Q(\u_i2c.rx_byte[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5087_ (.CLK(clknet_leaf_35_clk),
    .D(_0303_),
    .RESET_B(net326),
    .Q(\u_i2c.shreg[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5088_ (.CLK(clknet_leaf_36_clk),
    .D(_0304_),
    .RESET_B(net327),
    .Q(\u_i2c.temp_hi[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5089_ (.CLK(clknet_leaf_35_clk),
    .D(net571),
    .RESET_B(net327),
    .Q(\u_i2c.temp_hi[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5090_ (.CLK(clknet_leaf_38_clk),
    .D(_0306_),
    .RESET_B(net333),
    .Q(\u_i2c.temp_hi[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5091_ (.CLK(clknet_leaf_35_clk),
    .D(_0307_),
    .RESET_B(net327),
    .Q(\u_i2c.temp_hi[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5092_ (.CLK(clknet_leaf_39_clk),
    .D(_0308_),
    .RESET_B(net348),
    .Q(\u_i2c.temp_hi[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5093_ (.CLK(clknet_leaf_39_clk),
    .D(_0309_),
    .RESET_B(net345),
    .Q(\u_i2c.temp_hi[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5094_ (.CLK(clknet_leaf_38_clk),
    .D(_0310_),
    .RESET_B(net345),
    .Q(\u_i2c.temp_hi[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5095_ (.CLK(clknet_leaf_38_clk),
    .D(net580),
    .RESET_B(net344),
    .Q(\u_i2c.temp_hi[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5096_ (.CLK(clknet_leaf_39_clk),
    .D(_0312_),
    .RESET_B(net348),
    .Q(\u_i2c.temp_lo[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5097_ (.CLK(clknet_leaf_43_clk),
    .D(net532),
    .RESET_B(net345),
    .Q(\u_i2c.temp_lo[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5098_ (.CLK(clknet_leaf_38_clk),
    .D(_0314_),
    .RESET_B(net345),
    .Q(\u_i2c.temp_lo[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5099_ (.CLK(clknet_leaf_38_clk),
    .D(net632),
    .RESET_B(net344),
    .Q(\u_i2c.temp_lo[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5100_ (.CLK(clknet_leaf_21_clk),
    .D(_0316_),
    .RESET_B(net263),
    .Q(\u_i2c.attempt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5101_ (.CLK(clknet_leaf_20_clk),
    .D(_0317_),
    .RESET_B(net263),
    .Q(\u_i2c.attempt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5102_ (.CLK(clknet_leaf_19_clk),
    .D(_0318_),
    .RESET_B(net266),
    .Q(\u_i2c.attempt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5103_ (.CLK(clknet_leaf_20_clk),
    .D(_0319_),
    .RESET_B(net266),
    .Q(\u_i2c.attempt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5104_ (.CLK(clknet_leaf_18_clk),
    .D(_0320_),
    .RESET_B(net267),
    .Q(\u_i2c.attempt[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5105_ (.CLK(clknet_leaf_21_clk),
    .D(_0321_),
    .RESET_B(net267),
    .Q(\u_i2c.attempt[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5106_ (.CLK(clknet_leaf_22_clk),
    .D(_0322_),
    .RESET_B(net268),
    .Q(\u_i2c.attempt[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5107_ (.CLK(clknet_leaf_22_clk),
    .D(_0323_),
    .RESET_B(net269),
    .Q(\u_i2c.attempt[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5108_ (.CLK(clknet_leaf_25_clk),
    .D(_0324_),
    .RESET_B(net285),
    .Q(\u_i2c.ack_bit ));
 sky130_fd_sc_hd__dfrtp_2 _5109_ (.CLK(clknet_leaf_35_clk),
    .D(_0325_),
    .RESET_B(net326),
    .Q(\u_i2c.rx_bit ));
 sky130_fd_sc_hd__dfrtp_2 _5110_ (.CLK(clknet_leaf_23_clk),
    .D(_0326_),
    .RESET_B(net280),
    .Q(\u_i2c.err_nack_r ));
 sky130_fd_sc_hd__dfxtp_2 _5111_ (.CLK(clknet_leaf_76_clk),
    .D(net379),
    .Q(\rx_data[0] ));
 sky130_fd_sc_hd__dfxtp_2 _5112_ (.CLK(clknet_leaf_1_clk),
    .D(_0328_),
    .Q(\rx_data[1] ));
 sky130_fd_sc_hd__dfxtp_2 _5113_ (.CLK(clknet_leaf_1_clk),
    .D(_0329_),
    .Q(\rx_data[2] ));
 sky130_fd_sc_hd__dfxtp_2 _5114_ (.CLK(clknet_leaf_76_clk),
    .D(_0330_),
    .Q(\u_rx.data[3] ));
 sky130_fd_sc_hd__dfxtp_2 _5115_ (.CLK(clknet_leaf_76_clk),
    .D(_0331_),
    .Q(\u_rx.data[4] ));
 sky130_fd_sc_hd__dfxtp_2 _5116_ (.CLK(clknet_leaf_76_clk),
    .D(net429),
    .Q(\u_rx.data[5] ));
 sky130_fd_sc_hd__dfxtp_2 _5117_ (.CLK(clknet_leaf_0_clk),
    .D(_0333_),
    .Q(\u_rx.data[6] ));
 sky130_fd_sc_hd__dfxtp_2 _5118_ (.CLK(clknet_leaf_77_clk),
    .D(_0334_),
    .Q(\u_rx.data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5119_ (.CLK(clknet_leaf_1_clk),
    .D(_0335_),
    .RESET_B(net216),
    .Q(\u_rx.shreg[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5120_ (.CLK(clknet_leaf_1_clk),
    .D(_0336_),
    .RESET_B(net216),
    .Q(\u_rx.shreg[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5121_ (.CLK(clknet_leaf_1_clk),
    .D(_0337_),
    .RESET_B(net216),
    .Q(\u_rx.shreg[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5122_ (.CLK(clknet_leaf_1_clk),
    .D(net377),
    .RESET_B(net216),
    .Q(\u_rx.shreg[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5123_ (.CLK(clknet_leaf_76_clk),
    .D(_0339_),
    .RESET_B(net213),
    .Q(\u_rx.shreg[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5124_ (.CLK(clknet_leaf_77_clk),
    .D(_0340_),
    .RESET_B(net213),
    .Q(\u_rx.shreg[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5125_ (.CLK(clknet_leaf_79_clk),
    .D(_0341_),
    .RESET_B(net209),
    .Q(\u_rx.shreg[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5126_ (.CLK(clknet_leaf_77_clk),
    .D(_0342_),
    .RESET_B(net209),
    .Q(\u_rx.shreg[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5127_ (.CLK(clknet_leaf_73_clk),
    .D(_0343_),
    .RESET_B(net232),
    .Q(\u_rx.cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5128_ (.CLK(clknet_leaf_72_clk),
    .D(_0344_),
    .RESET_B(net232),
    .Q(\u_rx.cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5129_ (.CLK(clknet_leaf_72_clk),
    .D(_0345_),
    .RESET_B(net232),
    .Q(\u_rx.cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5130_ (.CLK(clknet_leaf_73_clk),
    .D(_0346_),
    .RESET_B(net232),
    .Q(\u_rx.cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5131_ (.CLK(clknet_leaf_73_clk),
    .D(_0347_),
    .RESET_B(net231),
    .Q(\u_rx.cnt[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5132_ (.CLK(clknet_leaf_73_clk),
    .D(_0348_),
    .RESET_B(net231),
    .Q(\u_rx.cnt[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5133_ (.CLK(clknet_leaf_73_clk),
    .D(_0349_),
    .RESET_B(net232),
    .Q(\u_rx.cnt[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5134_ (.CLK(clknet_leaf_73_clk),
    .D(_0350_),
    .RESET_B(net231),
    .Q(\u_rx.cnt[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5135_ (.CLK(clknet_leaf_73_clk),
    .D(_0351_),
    .RESET_B(net231),
    .Q(\u_rx.cnt[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5136_ (.CLK(clknet_leaf_73_clk),
    .D(_0352_),
    .RESET_B(net231),
    .Q(\u_rx.cnt[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5137_ (.CLK(clknet_leaf_73_clk),
    .D(_0353_),
    .RESET_B(net214),
    .Q(\u_rx.cnt[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5138_ (.CLK(clknet_leaf_73_clk),
    .D(_0354_),
    .RESET_B(net214),
    .Q(\u_rx.cnt[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5139_ (.CLK(clknet_leaf_77_clk),
    .D(_0355_),
    .RESET_B(net214),
    .Q(\u_rx.cnt[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5140_ (.CLK(clknet_leaf_77_clk),
    .D(_0356_),
    .RESET_B(net215),
    .Q(\u_rx.cnt[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5141_ (.CLK(clknet_leaf_77_clk),
    .D(_0357_),
    .RESET_B(net215),
    .Q(\u_rx.cnt[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5142_ (.CLK(clknet_leaf_77_clk),
    .D(_0358_),
    .RESET_B(net214),
    .Q(\u_rx.cnt[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5143_ (.CLK(clknet_leaf_78_clk),
    .D(_0359_),
    .RESET_B(net209),
    .Q(\u_rx.bitidx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5144_ (.CLK(clknet_leaf_78_clk),
    .D(_0360_),
    .RESET_B(net209),
    .Q(\u_rx.bitidx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5145_ (.CLK(clknet_leaf_78_clk),
    .D(_0361_),
    .RESET_B(net209),
    .Q(\u_rx.bitidx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5146_ (.CLK(clknet_leaf_78_clk),
    .D(_0362_),
    .RESET_B(net209),
    .Q(\u_rx.bitidx[3] ));
 sky130_fd_sc_hd__dfstp_2 _5147_ (.CLK(clknet_leaf_40_clk),
    .D(_0363_),
    .SET_B(net331),
    .Q(net8));
 sky130_fd_sc_hd__dfrtp_2 _5148_ (.CLK(clknet_leaf_39_clk),
    .D(_0364_),
    .RESET_B(net348),
    .Q(tx_busy));
 sky130_fd_sc_hd__dfrtp_2 _5149_ (.CLK(clknet_leaf_41_clk),
    .D(_0365_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5150_ (.CLK(clknet_leaf_41_clk),
    .D(_0366_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5151_ (.CLK(clknet_leaf_42_clk),
    .D(_0367_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5152_ (.CLK(clknet_leaf_42_clk),
    .D(_0368_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5153_ (.CLK(clknet_leaf_41_clk),
    .D(_0369_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5154_ (.CLK(clknet_leaf_42_clk),
    .D(_0370_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5155_ (.CLK(clknet_leaf_42_clk),
    .D(_0371_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5156_ (.CLK(clknet_leaf_41_clk),
    .D(_0372_),
    .RESET_B(net353),
    .Q(\u_tx.cnt[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5157_ (.CLK(clknet_leaf_41_clk),
    .D(_0373_),
    .RESET_B(net353),
    .Q(\u_tx.cnt[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5158_ (.CLK(clknet_leaf_41_clk),
    .D(_0374_),
    .RESET_B(net353),
    .Q(\u_tx.cnt[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5159_ (.CLK(clknet_leaf_41_clk),
    .D(_0375_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5160_ (.CLK(clknet_leaf_41_clk),
    .D(_0376_),
    .RESET_B(net352),
    .Q(\u_tx.cnt[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5161_ (.CLK(clknet_leaf_41_clk),
    .D(_0377_),
    .RESET_B(net351),
    .Q(\u_tx.cnt[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5162_ (.CLK(clknet_leaf_40_clk),
    .D(_0378_),
    .RESET_B(net348),
    .Q(\u_tx.cnt[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5163_ (.CLK(clknet_leaf_40_clk),
    .D(_0379_),
    .RESET_B(net348),
    .Q(\u_tx.cnt[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5164_ (.CLK(clknet_leaf_40_clk),
    .D(_0380_),
    .RESET_B(net348),
    .Q(\u_tx.cnt[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5165_ (.CLK(clknet_leaf_40_clk),
    .D(_0381_),
    .RESET_B(net346),
    .Q(\u_tx.bitidx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5166_ (.CLK(clknet_leaf_40_clk),
    .D(_0382_),
    .RESET_B(net347),
    .Q(\u_tx.bitidx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5167_ (.CLK(clknet_leaf_40_clk),
    .D(_0383_),
    .RESET_B(net346),
    .Q(\u_tx.bitidx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5168_ (.CLK(clknet_leaf_40_clk),
    .D(_0384_),
    .RESET_B(net346),
    .Q(\u_tx.bitidx[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5169_ (.CLK(clknet_leaf_53_clk),
    .D(_0385_),
    .RESET_B(net308),
    .Q(\r_temp_filtered[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5170_ (.CLK(clknet_leaf_48_clk),
    .D(_0386_),
    .RESET_B(net336),
    .Q(\r_temp_filtered[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5171_ (.CLK(clknet_leaf_48_clk),
    .D(_0387_),
    .RESET_B(net336),
    .Q(\r_temp_filtered[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5172_ (.CLK(clknet_leaf_48_clk),
    .D(_0388_),
    .RESET_B(net335),
    .Q(\r_temp_filtered[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5173_ (.CLK(clknet_leaf_47_clk),
    .D(_0389_),
    .RESET_B(net338),
    .Q(\r_temp_filtered[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5174_ (.CLK(clknet_leaf_47_clk),
    .D(_0390_),
    .RESET_B(net338),
    .Q(\r_temp_filtered[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5175_ (.CLK(clknet_leaf_47_clk),
    .D(_0391_),
    .RESET_B(net338),
    .Q(\r_temp_filtered[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5176_ (.CLK(clknet_leaf_53_clk),
    .D(_0392_),
    .RESET_B(net307),
    .Q(\r_temp_filtered[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5177_ (.CLK(clknet_leaf_52_clk),
    .D(_0393_),
    .RESET_B(net308),
    .Q(\r_temp_filtered[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5178_ (.CLK(clknet_leaf_52_clk),
    .D(_0394_),
    .RESET_B(net309),
    .Q(\r_temp_filtered[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5179_ (.CLK(clknet_leaf_52_clk),
    .D(_0395_),
    .RESET_B(net310),
    .Q(\r_temp_filtered[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5180_ (.CLK(clknet_leaf_56_clk),
    .D(_0396_),
    .RESET_B(net310),
    .Q(\r_temp_filtered[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5181_ (.CLK(clknet_leaf_64_clk),
    .D(_0397_),
    .RESET_B(net302),
    .Q(\r_temp_filtered[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5182_ (.CLK(clknet_leaf_59_clk),
    .D(_0398_),
    .RESET_B(net302),
    .Q(\r_temp_filtered[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5183_ (.CLK(clknet_leaf_59_clk),
    .D(_0399_),
    .RESET_B(net302),
    .Q(\r_temp_filtered[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5184_ (.CLK(clknet_leaf_59_clk),
    .D(_0400_),
    .RESET_B(net302),
    .Q(\r_temp_filtered[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5185_ (.CLK(clknet_leaf_54_clk),
    .D(_0401_),
    .RESET_B(net308),
    .Q(\r_temp_min[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5186_ (.CLK(clknet_leaf_44_clk),
    .D(_0402_),
    .RESET_B(net336),
    .Q(\r_temp_min[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5187_ (.CLK(clknet_leaf_44_clk),
    .D(_0403_),
    .RESET_B(net336),
    .Q(\r_temp_min[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5188_ (.CLK(clknet_leaf_45_clk),
    .D(_0404_),
    .RESET_B(net341),
    .Q(\r_temp_min[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5189_ (.CLK(clknet_leaf_46_clk),
    .D(_0405_),
    .RESET_B(net340),
    .Q(\r_temp_min[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5190_ (.CLK(clknet_leaf_46_clk),
    .D(_0406_),
    .RESET_B(net340),
    .Q(\r_temp_min[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5191_ (.CLK(clknet_leaf_46_clk),
    .D(_0407_),
    .RESET_B(net340),
    .Q(\r_temp_min[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5192_ (.CLK(clknet_leaf_54_clk),
    .D(_0408_),
    .RESET_B(net315),
    .Q(\r_temp_min[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5193_ (.CLK(clknet_leaf_54_clk),
    .D(_0409_),
    .RESET_B(net315),
    .Q(\r_temp_min[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5194_ (.CLK(clknet_leaf_56_clk),
    .D(_0410_),
    .RESET_B(net312),
    .Q(\r_temp_min[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5195_ (.CLK(clknet_leaf_55_clk),
    .D(_0411_),
    .RESET_B(net313),
    .Q(\r_temp_min[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5196_ (.CLK(clknet_leaf_55_clk),
    .D(_0412_),
    .RESET_B(net313),
    .Q(\r_temp_min[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5197_ (.CLK(clknet_leaf_56_clk),
    .D(_0413_),
    .RESET_B(net313),
    .Q(\r_temp_min[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5198_ (.CLK(clknet_leaf_57_clk),
    .D(_0414_),
    .RESET_B(net305),
    .Q(\r_temp_min[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5199_ (.CLK(clknet_leaf_57_clk),
    .D(_0415_),
    .RESET_B(net306),
    .Q(\r_temp_min[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5200_ (.CLK(clknet_leaf_58_clk),
    .D(_0416_),
    .RESET_B(net303),
    .Q(\r_temp_min[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5201_ (.CLK(clknet_leaf_53_clk),
    .D(_0417_),
    .RESET_B(net308),
    .Q(\r_temp_max[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5202_ (.CLK(clknet_leaf_48_clk),
    .D(_0418_),
    .RESET_B(net335),
    .Q(\r_temp_max[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5203_ (.CLK(clknet_leaf_44_clk),
    .D(_0419_),
    .RESET_B(net336),
    .Q(\r_temp_max[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5204_ (.CLK(clknet_leaf_48_clk),
    .D(_0420_),
    .RESET_B(net335),
    .Q(\r_temp_max[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5205_ (.CLK(clknet_leaf_47_clk),
    .D(_0421_),
    .RESET_B(net338),
    .Q(\r_temp_max[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5206_ (.CLK(clknet_leaf_47_clk),
    .D(_0422_),
    .RESET_B(net338),
    .Q(\r_temp_max[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5207_ (.CLK(clknet_leaf_47_clk),
    .D(_0423_),
    .RESET_B(net338),
    .Q(\r_temp_max[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5208_ (.CLK(clknet_leaf_53_clk),
    .D(_0424_),
    .RESET_B(net308),
    .Q(\r_temp_max[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5209_ (.CLK(clknet_leaf_52_clk),
    .D(_0425_),
    .RESET_B(net311),
    .Q(\r_temp_max[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5210_ (.CLK(clknet_leaf_52_clk),
    .D(_0426_),
    .RESET_B(net308),
    .Q(\r_temp_max[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5211_ (.CLK(clknet_leaf_52_clk),
    .D(_0427_),
    .RESET_B(net310),
    .Q(\r_temp_max[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5212_ (.CLK(clknet_leaf_56_clk),
    .D(_0428_),
    .RESET_B(net310),
    .Q(\r_temp_max[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5213_ (.CLK(clknet_leaf_64_clk),
    .D(_0429_),
    .RESET_B(net300),
    .Q(\r_temp_max[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5214_ (.CLK(clknet_leaf_63_clk),
    .D(_0430_),
    .RESET_B(net293),
    .Q(\r_temp_max[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5215_ (.CLK(clknet_leaf_59_clk),
    .D(_0431_),
    .RESET_B(net302),
    .Q(\r_temp_max[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5216_ (.CLK(clknet_leaf_59_clk),
    .D(_0432_),
    .RESET_B(net293),
    .Q(\r_temp_max[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5217_ (.CLK(clknet_leaf_10_clk),
    .D(_0433_),
    .RESET_B(net275),
    .Q(f_sample_valid));
 sky130_fd_sc_hd__dfrtp_2 _5218_ (.CLK(clknet_leaf_53_clk),
    .D(net457),
    .RESET_B(net308),
    .Q(f_filter_init));
 sky130_fd_sc_hd__dfxtp_2 _5219_ (.CLK(clknet_leaf_26_clk),
    .D(net373),
    .Q(\i2c_addr[0] ));
 sky130_fd_sc_hd__dfxtp_2 _5220_ (.CLK(clknet_leaf_26_clk),
    .D(net391),
    .Q(\i2c_addr[1] ));
 sky130_fd_sc_hd__dfxtp_2 _5221_ (.CLK(clknet_leaf_34_clk),
    .D(net375),
    .Q(\i2c_addr[2] ));
 sky130_fd_sc_hd__dfxtp_2 _5222_ (.CLK(clknet_leaf_34_clk),
    .D(_0438_),
    .Q(\i2c_addr[3] ));
 sky130_fd_sc_hd__dfxtp_2 _5223_ (.CLK(clknet_leaf_33_clk),
    .D(net382),
    .Q(\i2c_addr[4] ));
 sky130_fd_sc_hd__dfxtp_2 _5224_ (.CLK(clknet_leaf_34_clk),
    .D(net370),
    .Q(\i2c_addr[5] ));
 sky130_fd_sc_hd__dfxtp_2 _5225_ (.CLK(clknet_leaf_25_clk),
    .D(_0441_),
    .Q(\i2c_addr[6] ));
 sky130_fd_sc_hd__dfxtp_2 _5226_ (.CLK(clknet_leaf_19_clk),
    .D(net398),
    .Q(\i2c_retry[0] ));
 sky130_fd_sc_hd__dfxtp_2 _5227_ (.CLK(clknet_leaf_18_clk),
    .D(_0443_),
    .Q(\i2c_retry[1] ));
 sky130_fd_sc_hd__dfxtp_2 _5228_ (.CLK(clknet_leaf_19_clk),
    .D(net411),
    .Q(\i2c_retry[2] ));
 sky130_fd_sc_hd__dfxtp_2 _5229_ (.CLK(clknet_leaf_18_clk),
    .D(net402),
    .Q(\i2c_retry[3] ));
 sky130_fd_sc_hd__dfxtp_2 _5230_ (.CLK(clknet_leaf_18_clk),
    .D(net405),
    .Q(\i2c_retry[4] ));
 sky130_fd_sc_hd__dfxtp_2 _5231_ (.CLK(clknet_leaf_18_clk),
    .D(net408),
    .Q(\i2c_retry[5] ));
 sky130_fd_sc_hd__dfxtp_2 _5232_ (.CLK(clknet_leaf_18_clk),
    .D(net393),
    .Q(\i2c_retry[6] ));
 sky130_fd_sc_hd__dfxtp_2 _5233_ (.CLK(clknet_leaf_22_clk),
    .D(net396),
    .Q(\i2c_retry[7] ));
 sky130_fd_sc_hd__dfxtp_2 _5234_ (.CLK(clknet_leaf_16_clk),
    .D(net400),
    .Q(\i2c_timeout[0] ));
 sky130_fd_sc_hd__dfxtp_2 _5235_ (.CLK(clknet_leaf_16_clk),
    .D(net434),
    .Q(\i2c_timeout[1] ));
 sky130_fd_sc_hd__dfxtp_2 _5236_ (.CLK(clknet_leaf_16_clk),
    .D(_0452_),
    .Q(\i2c_timeout[2] ));
 sky130_fd_sc_hd__dfxtp_2 _5237_ (.CLK(clknet_leaf_16_clk),
    .D(net417),
    .Q(\i2c_timeout[3] ));
 sky130_fd_sc_hd__dfxtp_2 _5238_ (.CLK(clknet_leaf_16_clk),
    .D(net425),
    .Q(\i2c_timeout[4] ));
 sky130_fd_sc_hd__dfxtp_2 _5239_ (.CLK(clknet_leaf_16_clk),
    .D(_0455_),
    .Q(\i2c_timeout[5] ));
 sky130_fd_sc_hd__dfxtp_2 _5240_ (.CLK(clknet_leaf_16_clk),
    .D(_0456_),
    .Q(\i2c_timeout[6] ));
 sky130_fd_sc_hd__dfxtp_2 _5241_ (.CLK(clknet_leaf_18_clk),
    .D(net635),
    .Q(\i2c_timeout[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5242_ (.CLK(clknet_leaf_7_clk),
    .D(_0458_),
    .RESET_B(net228),
    .Q(\ms_cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5243_ (.CLK(clknet_leaf_9_clk),
    .D(_0459_),
    .RESET_B(net243),
    .Q(\ms_cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5244_ (.CLK(clknet_leaf_8_clk),
    .D(_0460_),
    .RESET_B(net243),
    .Q(\ms_cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5245_ (.CLK(clknet_leaf_8_clk),
    .D(_0461_),
    .RESET_B(net241),
    .Q(\ms_cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5246_ (.CLK(clknet_leaf_7_clk),
    .D(_0462_),
    .RESET_B(net241),
    .Q(\ms_cnt[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5247_ (.CLK(clknet_leaf_8_clk),
    .D(_0463_),
    .RESET_B(net241),
    .Q(\ms_cnt[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5248_ (.CLK(clknet_leaf_69_clk),
    .D(_0464_),
    .RESET_B(net241),
    .Q(\ms_cnt[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5249_ (.CLK(clknet_leaf_2_clk),
    .D(_0465_),
    .RESET_B(net224),
    .Q(\ms_cnt[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5250_ (.CLK(clknet_leaf_2_clk),
    .D(_0466_),
    .RESET_B(net224),
    .Q(\ms_cnt[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5251_ (.CLK(clknet_leaf_2_clk),
    .D(_0467_),
    .RESET_B(net224),
    .Q(\ms_cnt[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5252_ (.CLK(clknet_leaf_2_clk),
    .D(_0468_),
    .RESET_B(net224),
    .Q(\ms_cnt[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5253_ (.CLK(clknet_leaf_3_clk),
    .D(_0469_),
    .RESET_B(net222),
    .Q(\ms_cnt[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5254_ (.CLK(clknet_leaf_3_clk),
    .D(_0470_),
    .RESET_B(net222),
    .Q(\ms_cnt[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5255_ (.CLK(clknet_leaf_4_clk),
    .D(_0471_),
    .RESET_B(net222),
    .Q(\ms_cnt[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5256_ (.CLK(clknet_leaf_4_clk),
    .D(_0472_),
    .RESET_B(net222),
    .Q(\ms_cnt[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5257_ (.CLK(clknet_leaf_4_clk),
    .D(_0473_),
    .RESET_B(net222),
    .Q(\ms_cnt[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5258_ (.CLK(clknet_leaf_4_clk),
    .D(_0474_),
    .RESET_B(net222),
    .Q(\ms_cnt[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5259_ (.CLK(clknet_leaf_4_clk),
    .D(_0475_),
    .RESET_B(net220),
    .Q(\ms_cnt[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5260_ (.CLK(clknet_leaf_4_clk),
    .D(_0476_),
    .RESET_B(net220),
    .Q(\ms_cnt[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5261_ (.CLK(clknet_leaf_4_clk),
    .D(_0477_),
    .RESET_B(net220),
    .Q(\ms_cnt[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5262_ (.CLK(clknet_leaf_5_clk),
    .D(_0478_),
    .RESET_B(net220),
    .Q(\ms_cnt[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5263_ (.CLK(clknet_leaf_5_clk),
    .D(_0479_),
    .RESET_B(net220),
    .Q(\ms_cnt[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5264_ (.CLK(clknet_leaf_5_clk),
    .D(_0480_),
    .RESET_B(net220),
    .Q(\ms_cnt[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5265_ (.CLK(clknet_leaf_5_clk),
    .D(_0481_),
    .RESET_B(net219),
    .Q(\ms_cnt[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5266_ (.CLK(clknet_leaf_15_clk),
    .D(_0482_),
    .RESET_B(net256),
    .Q(\ms_cnt[24] ));
 sky130_fd_sc_hd__dfrtp_2 _5267_ (.CLK(clknet_leaf_15_clk),
    .D(_0483_),
    .RESET_B(net256),
    .Q(\ms_cnt[25] ));
 sky130_fd_sc_hd__dfrtp_2 _5268_ (.CLK(clknet_leaf_15_clk),
    .D(_0484_),
    .RESET_B(net256),
    .Q(\ms_cnt[26] ));
 sky130_fd_sc_hd__dfrtp_2 _5269_ (.CLK(clknet_leaf_15_clk),
    .D(_0485_),
    .RESET_B(net256),
    .Q(\ms_cnt[27] ));
 sky130_fd_sc_hd__dfrtp_2 _5270_ (.CLK(clknet_leaf_15_clk),
    .D(_0486_),
    .RESET_B(net254),
    .Q(\ms_cnt[28] ));
 sky130_fd_sc_hd__dfrtp_2 _5271_ (.CLK(clknet_leaf_15_clk),
    .D(_0487_),
    .RESET_B(net254),
    .Q(\ms_cnt[29] ));
 sky130_fd_sc_hd__dfrtp_2 _5272_ (.CLK(clknet_leaf_15_clk),
    .D(_0488_),
    .RESET_B(net254),
    .Q(\ms_cnt[30] ));
 sky130_fd_sc_hd__dfrtp_2 _5273_ (.CLK(clknet_leaf_15_clk),
    .D(_0489_),
    .RESET_B(net254),
    .Q(\ms_cnt[31] ));
 sky130_fd_sc_hd__dfrtp_2 _5274_ (.CLK(clknet_leaf_9_clk),
    .D(_0490_),
    .RESET_B(net249),
    .Q(\r_sample_period[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5275_ (.CLK(clknet_leaf_10_clk),
    .D(_0491_),
    .RESET_B(net275),
    .Q(\r_sample_period[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5276_ (.CLK(clknet_leaf_9_clk),
    .D(_0492_),
    .RESET_B(net249),
    .Q(\r_sample_period[2] ));
 sky130_fd_sc_hd__dfstp_2 _5277_ (.CLK(clknet_leaf_68_clk),
    .D(_0493_),
    .SET_B(net242),
    .Q(\r_sample_period[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5278_ (.CLK(clknet_leaf_66_clk),
    .D(_0494_),
    .RESET_B(net250),
    .Q(\r_sample_period[4] ));
 sky130_fd_sc_hd__dfstp_2 _5279_ (.CLK(clknet_leaf_68_clk),
    .D(_0495_),
    .SET_B(net246),
    .Q(\r_sample_period[5] ));
 sky130_fd_sc_hd__dfstp_2 _5280_ (.CLK(clknet_leaf_68_clk),
    .D(_0496_),
    .SET_B(net242),
    .Q(\r_sample_period[6] ));
 sky130_fd_sc_hd__dfstp_2 _5281_ (.CLK(clknet_leaf_68_clk),
    .D(_0497_),
    .SET_B(net246),
    .Q(\r_sample_period[7] ));
 sky130_fd_sc_hd__dfstp_2 _5282_ (.CLK(clknet_leaf_68_clk),
    .D(_0498_),
    .SET_B(net246),
    .Q(\r_sample_period[8] ));
 sky130_fd_sc_hd__dfstp_2 _5283_ (.CLK(clknet_leaf_68_clk),
    .D(_0499_),
    .SET_B(net246),
    .Q(\r_sample_period[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5284_ (.CLK(clknet_leaf_67_clk),
    .D(_0500_),
    .RESET_B(net246),
    .Q(\r_sample_period[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5285_ (.CLK(clknet_leaf_67_clk),
    .D(net844),
    .RESET_B(net246),
    .Q(\r_sample_period[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5286_ (.CLK(clknet_leaf_67_clk),
    .D(_0502_),
    .RESET_B(net247),
    .Q(\r_sample_period[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5287_ (.CLK(clknet_leaf_70_clk),
    .D(_0503_),
    .RESET_B(net247),
    .Q(\r_sample_period[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5288_ (.CLK(clknet_leaf_68_clk),
    .D(_0504_),
    .RESET_B(net246),
    .Q(\r_sample_period[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5289_ (.CLK(clknet_leaf_8_clk),
    .D(_0505_),
    .RESET_B(net242),
    .Q(\r_sample_period[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5290_ (.CLK(clknet_leaf_7_clk),
    .D(_0506_),
    .RESET_B(net228),
    .Q(\r_sample_period[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5291_ (.CLK(clknet_leaf_6_clk),
    .D(_0507_),
    .RESET_B(net228),
    .Q(\r_sample_period[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5292_ (.CLK(clknet_leaf_5_clk),
    .D(_0508_),
    .RESET_B(net220),
    .Q(\r_sample_period[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5293_ (.CLK(clknet_leaf_7_clk),
    .D(_0509_),
    .RESET_B(net228),
    .Q(\r_sample_period[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5294_ (.CLK(clknet_leaf_5_clk),
    .D(net779),
    .RESET_B(net220),
    .Q(\r_sample_period[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5295_ (.CLK(clknet_leaf_6_clk),
    .D(_0511_),
    .RESET_B(net226),
    .Q(\r_sample_period[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5296_ (.CLK(clknet_leaf_14_clk),
    .D(net822),
    .RESET_B(net220),
    .Q(\r_sample_period[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5297_ (.CLK(clknet_leaf_6_clk),
    .D(_0513_),
    .RESET_B(net225),
    .Q(\r_sample_period[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5298_ (.CLK(clknet_leaf_14_clk),
    .D(_0514_),
    .RESET_B(net257),
    .Q(\r_sample_period[24] ));
 sky130_fd_sc_hd__dfrtp_2 _5299_ (.CLK(clknet_leaf_14_clk),
    .D(_0515_),
    .RESET_B(net257),
    .Q(\r_sample_period[25] ));
 sky130_fd_sc_hd__dfrtp_2 _5300_ (.CLK(clknet_leaf_14_clk),
    .D(_0516_),
    .RESET_B(net259),
    .Q(\r_sample_period[26] ));
 sky130_fd_sc_hd__dfrtp_2 _5301_ (.CLK(clknet_leaf_13_clk),
    .D(_0517_),
    .RESET_B(net258),
    .Q(\r_sample_period[27] ));
 sky130_fd_sc_hd__dfrtp_2 _5302_ (.CLK(clknet_leaf_14_clk),
    .D(_0518_),
    .RESET_B(net257),
    .Q(\r_sample_period[28] ));
 sky130_fd_sc_hd__dfrtp_2 _5303_ (.CLK(clknet_leaf_14_clk),
    .D(_0519_),
    .RESET_B(net259),
    .Q(\r_sample_period[29] ));
 sky130_fd_sc_hd__dfrtp_2 _5304_ (.CLK(clknet_leaf_15_clk),
    .D(_0520_),
    .RESET_B(net257),
    .Q(\r_sample_period[30] ));
 sky130_fd_sc_hd__dfrtp_2 _5305_ (.CLK(clknet_leaf_13_clk),
    .D(_0521_),
    .RESET_B(net258),
    .Q(\r_sample_period[31] ));
 sky130_fd_sc_hd__dfrtp_2 _5306_ (.CLK(clknet_leaf_31_clk),
    .D(_0522_),
    .RESET_B(net322),
    .Q(\r_alarm_low_warn[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5307_ (.CLK(clknet_leaf_32_clk),
    .D(_0523_),
    .RESET_B(net322),
    .Q(\r_alarm_low_warn[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5308_ (.CLK(clknet_leaf_32_clk),
    .D(_0524_),
    .RESET_B(net322),
    .Q(\r_alarm_low_warn[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5309_ (.CLK(clknet_leaf_30_clk),
    .D(_0525_),
    .RESET_B(net320),
    .Q(\r_alarm_low_warn[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5310_ (.CLK(clknet_leaf_49_clk),
    .D(_0526_),
    .RESET_B(net324),
    .Q(\r_alarm_low_warn[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5311_ (.CLK(clknet_leaf_49_clk),
    .D(_0527_),
    .RESET_B(net324),
    .Q(\r_alarm_low_warn[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5312_ (.CLK(clknet_leaf_51_clk),
    .D(_0528_),
    .RESET_B(net299),
    .Q(\r_alarm_low_warn[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5313_ (.CLK(clknet_leaf_51_clk),
    .D(_0529_),
    .RESET_B(net300),
    .Q(\r_alarm_low_warn[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5314_ (.CLK(clknet_leaf_64_clk),
    .D(_0530_),
    .RESET_B(net300),
    .Q(\r_alarm_low_warn[8] ));
 sky130_fd_sc_hd__dfstp_2 _5315_ (.CLK(clknet_leaf_62_clk),
    .D(_0531_),
    .SET_B(net288),
    .Q(\r_alarm_low_warn[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5316_ (.CLK(clknet_leaf_64_clk),
    .D(_0532_),
    .RESET_B(net300),
    .Q(\r_alarm_low_warn[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5317_ (.CLK(clknet_leaf_63_clk),
    .D(_0533_),
    .RESET_B(net293),
    .Q(\r_alarm_low_warn[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5318_ (.CLK(clknet_leaf_62_clk),
    .D(_0534_),
    .RESET_B(net288),
    .Q(\r_alarm_low_warn[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5319_ (.CLK(clknet_leaf_63_clk),
    .D(_0535_),
    .RESET_B(net293),
    .Q(\r_alarm_low_warn[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5320_ (.CLK(clknet_leaf_62_clk),
    .D(_0536_),
    .RESET_B(net289),
    .Q(\r_alarm_low_warn[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5321_ (.CLK(clknet_leaf_63_clk),
    .D(_0537_),
    .RESET_B(net293),
    .Q(\r_alarm_low_warn[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5322_ (.CLK(clknet_leaf_49_clk),
    .D(_0538_),
    .RESET_B(net324),
    .Q(\r_alarm_high_warn[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5323_ (.CLK(clknet_leaf_49_clk),
    .D(_0539_),
    .RESET_B(net322),
    .Q(\r_alarm_high_warn[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5324_ (.CLK(clknet_leaf_31_clk),
    .D(_0540_),
    .RESET_B(net322),
    .Q(\r_alarm_high_warn[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5325_ (.CLK(clknet_leaf_30_clk),
    .D(_0541_),
    .RESET_B(net320),
    .Q(\r_alarm_high_warn[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5326_ (.CLK(clknet_leaf_49_clk),
    .D(_0542_),
    .RESET_B(net324),
    .Q(\r_alarm_high_warn[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5327_ (.CLK(clknet_leaf_49_clk),
    .D(_0543_),
    .RESET_B(net324),
    .Q(\r_alarm_high_warn[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5328_ (.CLK(clknet_leaf_51_clk),
    .D(_0544_),
    .RESET_B(net299),
    .Q(\r_alarm_high_warn[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5329_ (.CLK(clknet_leaf_51_clk),
    .D(_0545_),
    .RESET_B(net300),
    .Q(\r_alarm_high_warn[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5330_ (.CLK(clknet_leaf_64_clk),
    .D(_0546_),
    .RESET_B(net300),
    .Q(\r_alarm_high_warn[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5331_ (.CLK(clknet_leaf_62_clk),
    .D(_0547_),
    .RESET_B(net288),
    .Q(\r_alarm_high_warn[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5332_ (.CLK(clknet_leaf_64_clk),
    .D(_0548_),
    .RESET_B(net300),
    .Q(\r_alarm_high_warn[10] ));
 sky130_fd_sc_hd__dfstp_2 _5333_ (.CLK(clknet_leaf_62_clk),
    .D(_0549_),
    .SET_B(net288),
    .Q(\r_alarm_high_warn[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5334_ (.CLK(clknet_leaf_61_clk),
    .D(_0550_),
    .RESET_B(net289),
    .Q(\r_alarm_high_warn[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5335_ (.CLK(clknet_leaf_60_clk),
    .D(_0551_),
    .RESET_B(net292),
    .Q(\r_alarm_high_warn[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5336_ (.CLK(clknet_leaf_61_clk),
    .D(_0552_),
    .RESET_B(net289),
    .Q(\r_alarm_high_warn[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5337_ (.CLK(clknet_leaf_62_clk),
    .D(_0553_),
    .RESET_B(net294),
    .Q(\r_alarm_high_warn[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5338_ (.CLK(clknet_leaf_10_clk),
    .D(_0554_),
    .RESET_B(net250),
    .Q(\r_scratch[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5339_ (.CLK(clknet_leaf_28_clk),
    .D(_0555_),
    .RESET_B(net276),
    .Q(\r_scratch[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5340_ (.CLK(clknet_leaf_32_clk),
    .D(_0556_),
    .RESET_B(net322),
    .Q(\r_scratch[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5341_ (.CLK(clknet_leaf_30_clk),
    .D(_0557_),
    .RESET_B(net317),
    .Q(\r_scratch[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5342_ (.CLK(clknet_leaf_30_clk),
    .D(_0558_),
    .RESET_B(net317),
    .Q(\r_scratch[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5343_ (.CLK(clknet_leaf_66_clk),
    .D(_0559_),
    .RESET_B(net250),
    .Q(\r_scratch[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5344_ (.CLK(clknet_leaf_49_clk),
    .D(_0560_),
    .RESET_B(net324),
    .Q(\r_scratch[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5345_ (.CLK(clknet_leaf_50_clk),
    .D(_0561_),
    .RESET_B(net301),
    .Q(\r_scratch[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5346_ (.CLK(clknet_leaf_51_clk),
    .D(_0562_),
    .RESET_B(net301),
    .Q(\r_scratch[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5347_ (.CLK(clknet_leaf_65_clk),
    .D(_0563_),
    .RESET_B(net296),
    .Q(\r_scratch[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5348_ (.CLK(clknet_leaf_64_clk),
    .D(net462),
    .RESET_B(net300),
    .Q(\r_scratch[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5349_ (.CLK(clknet_leaf_65_clk),
    .D(net460),
    .RESET_B(net298),
    .Q(\r_scratch[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5350_ (.CLK(clknet_leaf_62_clk),
    .D(net511),
    .RESET_B(net287),
    .Q(\r_scratch[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5351_ (.CLK(clknet_leaf_63_clk),
    .D(net558),
    .RESET_B(net293),
    .Q(\r_scratch[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5352_ (.CLK(clknet_leaf_62_clk),
    .D(net619),
    .RESET_B(net294),
    .Q(\r_scratch[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5353_ (.CLK(clknet_leaf_8_clk),
    .D(net552),
    .RESET_B(net242),
    .Q(\r_scratch[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5354_ (.CLK(clknet_leaf_69_clk),
    .D(net500),
    .RESET_B(net242),
    .Q(\r_scratch[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5355_ (.CLK(clknet_leaf_9_clk),
    .D(net638),
    .RESET_B(net244),
    .Q(\r_scratch[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5356_ (.CLK(clknet_leaf_6_clk),
    .D(net471),
    .RESET_B(net226),
    .Q(\r_scratch[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5357_ (.CLK(clknet_leaf_13_clk),
    .D(_0573_),
    .RESET_B(net261),
    .Q(\r_scratch[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5358_ (.CLK(clknet_leaf_13_clk),
    .D(net549),
    .RESET_B(net259),
    .Q(\r_scratch[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5359_ (.CLK(clknet_leaf_6_clk),
    .D(net542),
    .RESET_B(net226),
    .Q(\r_scratch[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5360_ (.CLK(clknet_leaf_14_clk),
    .D(net525),
    .RESET_B(net258),
    .Q(\r_scratch[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5361_ (.CLK(clknet_leaf_12_clk),
    .D(net609),
    .RESET_B(net261),
    .Q(\r_scratch[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5362_ (.CLK(clknet_leaf_12_clk),
    .D(net683),
    .RESET_B(net261),
    .Q(\r_scratch[24] ));
 sky130_fd_sc_hd__dfrtp_2 _5363_ (.CLK(clknet_leaf_17_clk),
    .D(net537),
    .RESET_B(net260),
    .Q(\r_scratch[25] ));
 sky130_fd_sc_hd__dfrtp_2 _5364_ (.CLK(clknet_leaf_12_clk),
    .D(net567),
    .RESET_B(net262),
    .Q(\r_scratch[26] ));
 sky130_fd_sc_hd__dfrtp_2 _5365_ (.CLK(clknet_leaf_17_clk),
    .D(net504),
    .RESET_B(net262),
    .Q(\r_scratch[27] ));
 sky130_fd_sc_hd__dfrtp_2 _5366_ (.CLK(clknet_leaf_17_clk),
    .D(net530),
    .RESET_B(net262),
    .Q(\r_scratch[28] ));
 sky130_fd_sc_hd__dfrtp_2 _5367_ (.CLK(clknet_leaf_17_clk),
    .D(net488),
    .RESET_B(net262),
    .Q(\r_scratch[29] ));
 sky130_fd_sc_hd__dfrtp_2 _5368_ (.CLK(clknet_leaf_17_clk),
    .D(net704),
    .RESET_B(net262),
    .Q(\r_scratch[30] ));
 sky130_fd_sc_hd__dfrtp_2 _5369_ (.CLK(clknet_leaf_13_clk),
    .D(_0585_),
    .RESET_B(net261),
    .Q(\r_scratch[31] ));
 sky130_fd_sc_hd__dfxtp_2 _5370_ (.CLK(clknet_leaf_36_clk),
    .D(_0586_),
    .Q(\tx_data[0] ));
 sky130_fd_sc_hd__dfxtp_2 _5371_ (.CLK(clknet_leaf_37_clk),
    .D(_0587_),
    .Q(\tx_data[1] ));
 sky130_fd_sc_hd__dfxtp_2 _5372_ (.CLK(clknet_leaf_36_clk),
    .D(_0588_),
    .Q(\tx_data[2] ));
 sky130_fd_sc_hd__dfxtp_2 _5373_ (.CLK(clknet_leaf_37_clk),
    .D(_0589_),
    .Q(\tx_data[3] ));
 sky130_fd_sc_hd__dfxtp_2 _5374_ (.CLK(clknet_leaf_37_clk),
    .D(_0590_),
    .Q(\tx_data[4] ));
 sky130_fd_sc_hd__dfxtp_2 _5375_ (.CLK(clknet_leaf_36_clk),
    .D(_0591_),
    .Q(\tx_data[5] ));
 sky130_fd_sc_hd__dfxtp_2 _5376_ (.CLK(clknet_leaf_37_clk),
    .D(_0592_),
    .Q(\tx_data[6] ));
 sky130_fd_sc_hd__dfxtp_2 _5377_ (.CLK(clknet_leaf_37_clk),
    .D(_0593_),
    .Q(\tx_data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5378_ (.CLK(clknet_leaf_32_clk),
    .D(_0594_),
    .RESET_B(net322),
    .Q(\resp_val[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5379_ (.CLK(clknet_leaf_33_clk),
    .D(_0595_),
    .RESET_B(net332),
    .Q(\resp_val[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5380_ (.CLK(clknet_leaf_32_clk),
    .D(_0596_),
    .RESET_B(net321),
    .Q(\resp_val[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5381_ (.CLK(clknet_leaf_32_clk),
    .D(net586),
    .RESET_B(net344),
    .Q(\resp_val[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5382_ (.CLK(clknet_leaf_38_clk),
    .D(_0598_),
    .RESET_B(net333),
    .Q(\resp_val[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5383_ (.CLK(clknet_leaf_33_clk),
    .D(_0599_),
    .RESET_B(net329),
    .Q(\resp_val[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5384_ (.CLK(clknet_leaf_32_clk),
    .D(_0600_),
    .RESET_B(net323),
    .Q(\resp_val[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5385_ (.CLK(clknet_leaf_33_clk),
    .D(_0601_),
    .RESET_B(net333),
    .Q(\resp_val[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5386_ (.CLK(clknet_leaf_32_clk),
    .D(_0602_),
    .RESET_B(net322),
    .Q(\resp_val[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5387_ (.CLK(clknet_leaf_33_clk),
    .D(_0603_),
    .RESET_B(net332),
    .Q(\resp_val[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5388_ (.CLK(clknet_leaf_48_clk),
    .D(_0604_),
    .RESET_B(net323),
    .Q(\resp_val[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5389_ (.CLK(clknet_leaf_32_clk),
    .D(_0605_),
    .RESET_B(net333),
    .Q(\resp_val[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5390_ (.CLK(clknet_leaf_38_clk),
    .D(_0606_),
    .RESET_B(net333),
    .Q(\resp_val[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5391_ (.CLK(clknet_leaf_33_clk),
    .D(_0607_),
    .RESET_B(net333),
    .Q(\resp_val[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5392_ (.CLK(clknet_leaf_32_clk),
    .D(_0608_),
    .RESET_B(net333),
    .Q(\resp_val[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5393_ (.CLK(clknet_leaf_33_clk),
    .D(_0609_),
    .RESET_B(net333),
    .Q(\resp_val[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5394_ (.CLK(clknet_leaf_23_clk),
    .D(_0610_),
    .RESET_B(net278),
    .Q(\resp_val[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5395_ (.CLK(clknet_leaf_27_clk),
    .D(_0611_),
    .RESET_B(net278),
    .Q(\resp_val[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5396_ (.CLK(clknet_leaf_24_clk),
    .D(_0612_),
    .RESET_B(net268),
    .Q(\resp_val[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5397_ (.CLK(clknet_leaf_23_clk),
    .D(_0613_),
    .RESET_B(net268),
    .Q(\resp_val[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5398_ (.CLK(clknet_leaf_18_clk),
    .D(_0614_),
    .RESET_B(net268),
    .Q(\resp_val[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5399_ (.CLK(clknet_leaf_23_clk),
    .D(_0615_),
    .RESET_B(net278),
    .Q(\resp_val[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5400_ (.CLK(clknet_leaf_26_clk),
    .D(_0616_),
    .RESET_B(net283),
    .Q(\resp_val[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5401_ (.CLK(clknet_leaf_22_clk),
    .D(_0617_),
    .RESET_B(net277),
    .Q(\resp_val[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5402_ (.CLK(clknet_leaf_23_clk),
    .D(_0618_),
    .RESET_B(net278),
    .Q(\resp_val[24] ));
 sky130_fd_sc_hd__dfrtp_2 _5403_ (.CLK(clknet_leaf_27_clk),
    .D(_0619_),
    .RESET_B(net278),
    .Q(\resp_val[25] ));
 sky130_fd_sc_hd__dfrtp_2 _5404_ (.CLK(clknet_leaf_22_clk),
    .D(_0620_),
    .RESET_B(net268),
    .Q(\resp_val[26] ));
 sky130_fd_sc_hd__dfrtp_2 _5405_ (.CLK(clknet_leaf_23_clk),
    .D(net646),
    .RESET_B(net268),
    .Q(\resp_val[27] ));
 sky130_fd_sc_hd__dfrtp_2 _5406_ (.CLK(clknet_leaf_18_clk),
    .D(_0622_),
    .RESET_B(net268),
    .Q(\resp_val[28] ));
 sky130_fd_sc_hd__dfrtp_2 _5407_ (.CLK(clknet_leaf_23_clk),
    .D(_0623_),
    .RESET_B(net278),
    .Q(\resp_val[29] ));
 sky130_fd_sc_hd__dfrtp_2 _5408_ (.CLK(clknet_leaf_26_clk),
    .D(_0624_),
    .RESET_B(net283),
    .Q(\resp_val[30] ));
 sky130_fd_sc_hd__dfrtp_2 _5409_ (.CLK(clknet_leaf_23_clk),
    .D(_0625_),
    .RESET_B(net280),
    .Q(\resp_val[31] ));
 sky130_fd_sc_hd__dfrtp_2 _5410_ (.CLK(clknet_leaf_37_clk),
    .D(_0626_),
    .RESET_B(net343),
    .Q(\resp_idx[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5411_ (.CLK(clknet_leaf_37_clk),
    .D(_0627_),
    .RESET_B(net334),
    .Q(\resp_idx[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5412_ (.CLK(clknet_leaf_37_clk),
    .D(_0628_),
    .RESET_B(net334),
    .Q(\resp_idx[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5413_ (.CLK(clknet_leaf_76_clk),
    .D(_0629_),
    .RESET_B(net215),
    .Q(\br_state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5414_ (.CLK(clknet_leaf_74_clk),
    .D(_0630_),
    .RESET_B(net215),
    .Q(\br_state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5415_ (.CLK(clknet_leaf_76_clk),
    .D(_0631_),
    .RESET_B(net215),
    .Q(\br_state[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5416_ (.CLK(clknet_leaf_69_clk),
    .D(_0632_),
    .RESET_B(net233),
    .Q(\br_data[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5417_ (.CLK(clknet_leaf_9_clk),
    .D(_0633_),
    .RESET_B(net249),
    .Q(\br_data[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5418_ (.CLK(clknet_leaf_8_clk),
    .D(_0634_),
    .RESET_B(net244),
    .Q(\br_data[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5419_ (.CLK(clknet_leaf_8_clk),
    .D(_0635_),
    .RESET_B(net242),
    .Q(\br_data[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5420_ (.CLK(clknet_leaf_67_clk),
    .D(_0636_),
    .RESET_B(net249),
    .Q(\br_data[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5421_ (.CLK(clknet_leaf_68_clk),
    .D(_0637_),
    .RESET_B(net246),
    .Q(\br_data[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5422_ (.CLK(clknet_leaf_69_clk),
    .D(net589),
    .RESET_B(net244),
    .Q(\br_data[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5423_ (.CLK(clknet_leaf_74_clk),
    .D(_0639_),
    .RESET_B(net232),
    .Q(\br_data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5424_ (.CLK(clknet_leaf_70_clk),
    .D(net493),
    .RESET_B(net237),
    .Q(\br_data[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5425_ (.CLK(clknet_leaf_69_clk),
    .D(_0641_),
    .RESET_B(net237),
    .Q(\br_data[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5426_ (.CLK(clknet_leaf_70_clk),
    .D(_0642_),
    .RESET_B(net237),
    .Q(\br_data[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5427_ (.CLK(clknet_leaf_71_clk),
    .D(_0643_),
    .RESET_B(net237),
    .Q(\br_data[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5428_ (.CLK(clknet_leaf_71_clk),
    .D(_0644_),
    .RESET_B(net240),
    .Q(\br_data[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5429_ (.CLK(clknet_leaf_71_clk),
    .D(_0645_),
    .RESET_B(net240),
    .Q(\br_data[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5430_ (.CLK(clknet_leaf_72_clk),
    .D(_0646_),
    .RESET_B(net232),
    .Q(\br_data[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5431_ (.CLK(clknet_leaf_75_clk),
    .D(_0647_),
    .RESET_B(net217),
    .Q(\br_data[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5432_ (.CLK(clknet_leaf_2_clk),
    .D(net485),
    .RESET_B(net217),
    .Q(\br_data[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5433_ (.CLK(clknet_leaf_7_clk),
    .D(net495),
    .RESET_B(net228),
    .Q(\br_data[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5434_ (.CLK(clknet_leaf_3_clk),
    .D(_0650_),
    .RESET_B(net224),
    .Q(\br_data[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5435_ (.CLK(clknet_leaf_7_clk),
    .D(net468),
    .RESET_B(net228),
    .Q(\br_data[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5436_ (.CLK(clknet_leaf_3_clk),
    .D(_0652_),
    .RESET_B(net221),
    .Q(\br_data[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5437_ (.CLK(clknet_leaf_2_clk),
    .D(_0653_),
    .RESET_B(net224),
    .Q(\br_data[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5438_ (.CLK(clknet_leaf_4_clk),
    .D(_0654_),
    .RESET_B(net221),
    .Q(\br_data[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5439_ (.CLK(clknet_leaf_1_clk),
    .D(_0655_),
    .RESET_B(net216),
    .Q(\br_data[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5440_ (.CLK(clknet_leaf_68_clk),
    .D(_0656_),
    .RESET_B(net246),
    .Q(\wr_data[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5441_ (.CLK(clknet_leaf_9_clk),
    .D(_0657_),
    .RESET_B(net249),
    .Q(\wr_data[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5442_ (.CLK(clknet_leaf_8_clk),
    .D(_0658_),
    .RESET_B(net252),
    .Q(\wr_data[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5443_ (.CLK(clknet_leaf_8_clk),
    .D(_0659_),
    .RESET_B(net244),
    .Q(\wr_data[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5444_ (.CLK(clknet_leaf_67_clk),
    .D(_0660_),
    .RESET_B(net249),
    .Q(\wr_data[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5445_ (.CLK(clknet_leaf_68_clk),
    .D(_0661_),
    .RESET_B(net245),
    .Q(\wr_data[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5446_ (.CLK(clknet_leaf_69_clk),
    .D(_0662_),
    .RESET_B(net244),
    .Q(\wr_data[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5447_ (.CLK(clknet_leaf_72_clk),
    .D(_0663_),
    .RESET_B(net239),
    .Q(\wr_data[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5448_ (.CLK(clknet_leaf_70_clk),
    .D(_0664_),
    .RESET_B(net237),
    .Q(\wr_data[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5449_ (.CLK(clknet_leaf_70_clk),
    .D(_0665_),
    .RESET_B(net237),
    .Q(\wr_data[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5450_ (.CLK(clknet_leaf_71_clk),
    .D(_0666_),
    .RESET_B(net238),
    .Q(\wr_data[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5451_ (.CLK(clknet_leaf_71_clk),
    .D(_0667_),
    .RESET_B(net238),
    .Q(\wr_data[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5452_ (.CLK(clknet_leaf_71_clk),
    .D(_0668_),
    .RESET_B(net240),
    .Q(\wr_data[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5453_ (.CLK(clknet_leaf_71_clk),
    .D(_0669_),
    .RESET_B(net240),
    .Q(\wr_data[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5454_ (.CLK(clknet_leaf_72_clk),
    .D(_0670_),
    .RESET_B(net239),
    .Q(\wr_data[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5455_ (.CLK(clknet_leaf_75_clk),
    .D(_0671_),
    .RESET_B(net217),
    .Q(\wr_data[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5456_ (.CLK(clknet_leaf_2_clk),
    .D(_0672_),
    .RESET_B(net217),
    .Q(\wr_data[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5457_ (.CLK(clknet_leaf_7_clk),
    .D(net613),
    .RESET_B(net228),
    .Q(\wr_data[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5458_ (.CLK(clknet_leaf_3_clk),
    .D(_0674_),
    .RESET_B(net224),
    .Q(\wr_data[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5459_ (.CLK(clknet_leaf_7_clk),
    .D(_0675_),
    .RESET_B(net228),
    .Q(\wr_data[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5460_ (.CLK(clknet_leaf_4_clk),
    .D(net427),
    .RESET_B(net221),
    .Q(\wr_data[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5461_ (.CLK(clknet_leaf_3_clk),
    .D(net422),
    .RESET_B(net224),
    .Q(\wr_data[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5462_ (.CLK(clknet_leaf_4_clk),
    .D(net565),
    .RESET_B(net221),
    .Q(\wr_data[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5463_ (.CLK(clknet_leaf_2_clk),
    .D(_0679_),
    .RESET_B(net217),
    .Q(\wr_data[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5464_ (.CLK(clknet_leaf_2_clk),
    .D(_0680_),
    .RESET_B(net218),
    .Q(\wr_data[24] ));
 sky130_fd_sc_hd__dfrtp_2 _5465_ (.CLK(clknet_leaf_6_clk),
    .D(net873),
    .RESET_B(net226),
    .Q(\wr_data[25] ));
 sky130_fd_sc_hd__dfrtp_2 _5466_ (.CLK(clknet_leaf_6_clk),
    .D(_0682_),
    .RESET_B(net226),
    .Q(\wr_data[26] ));
 sky130_fd_sc_hd__dfrtp_2 _5467_ (.CLK(clknet_leaf_7_clk),
    .D(_0683_),
    .RESET_B(net223),
    .Q(\wr_data[27] ));
 sky130_fd_sc_hd__dfrtp_2 _5468_ (.CLK(clknet_leaf_5_clk),
    .D(_0684_),
    .RESET_B(net229),
    .Q(\wr_data[28] ));
 sky130_fd_sc_hd__dfrtp_2 _5469_ (.CLK(clknet_leaf_3_clk),
    .D(_0685_),
    .RESET_B(net224),
    .Q(\wr_data[29] ));
 sky130_fd_sc_hd__dfrtp_2 _5470_ (.CLK(clknet_leaf_5_clk),
    .D(net917),
    .RESET_B(net229),
    .Q(\wr_data[30] ));
 sky130_fd_sc_hd__dfrtp_2 _5471_ (.CLK(clknet_leaf_75_clk),
    .D(_0687_),
    .RESET_B(net218),
    .Q(\wr_data[31] ));
 sky130_fd_sc_hd__dfstp_2 _5472_ (.CLK(clknet_leaf_77_clk),
    .D(_0134_),
    .SET_B(net214),
    .Q(\u_rx.state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5473_ (.CLK(clknet_leaf_78_clk),
    .D(_0135_),
    .RESET_B(net209),
    .Q(\u_rx.state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5474_ (.CLK(clknet_leaf_77_clk),
    .D(_0136_),
    .RESET_B(net214),
    .Q(\u_rx.state[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5475_ (.CLK(clknet_leaf_78_clk),
    .D(net523),
    .RESET_B(net212),
    .Q(\u_rx.state[3] ));
 sky130_fd_sc_hd__dfstp_2 _5476_ (.CLK(clknet_leaf_25_clk),
    .D(_0130_),
    .SET_B(net282),
    .Q(\u_i2c.byte_step[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5477_ (.CLK(clknet_leaf_25_clk),
    .D(net775),
    .RESET_B(net326),
    .Q(\u_i2c.byte_step[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5478_ (.CLK(clknet_leaf_34_clk),
    .D(_0132_),
    .RESET_B(net285),
    .Q(\u_i2c.byte_step[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5479_ (.CLK(clknet_leaf_35_clk),
    .D(_0133_),
    .RESET_B(net326),
    .Q(\u_i2c.byte_step[4] ));
 sky130_fd_sc_hd__dfstp_2 _5480_ (.CLK(clknet_leaf_39_clk),
    .D(_0127_),
    .SET_B(net347),
    .Q(\resp_st[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5481_ (.CLK(clknet_leaf_39_clk),
    .D(_0128_),
    .RESET_B(net347),
    .Q(\resp_st[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5482_ (.CLK(clknet_leaf_39_clk),
    .D(_0129_),
    .RESET_B(net347),
    .Q(\resp_st[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5483_ (.CLK(clknet_leaf_39_clk),
    .D(net657),
    .RESET_B(net347),
    .Q(\resp_st[3] ));
 sky130_fd_sc_hd__dfstp_2 _5484_ (.CLK(clknet_leaf_9_clk),
    .D(_0124_),
    .SET_B(net248),
    .Q(\qstate[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5485_ (.CLK(clknet_leaf_58_clk),
    .D(_0119_),
    .RESET_B(net303),
    .Q(alarm_valid));
 sky130_fd_sc_hd__dfrtp_2 _5486_ (.CLK(clknet_leaf_28_clk),
    .D(_0120_),
    .RESET_B(net276),
    .Q(\qstate[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5487_ (.CLK(clknet_leaf_12_clk),
    .D(_0125_),
    .RESET_B(net273),
    .Q(\qstate[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5488_ (.CLK(clknet_leaf_10_clk),
    .D(_0126_),
    .RESET_B(net250),
    .Q(\qstate[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5489_ (.CLK(clknet_leaf_48_clk),
    .D(net84),
    .RESET_B(net335),
    .Q(ema_valid));
 sky130_fd_sc_hd__dfrtp_2 _5490_ (.CLK(clknet_leaf_26_clk),
    .D(_0085_),
    .RESET_B(net283),
    .Q(\r_sample_cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5491_ (.CLK(clknet_leaf_28_clk),
    .D(_0096_),
    .RESET_B(net276),
    .Q(\r_sample_cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5492_ (.CLK(clknet_leaf_31_clk),
    .D(_0107_),
    .RESET_B(net319),
    .Q(\r_sample_cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5493_ (.CLK(clknet_leaf_28_clk),
    .D(_0110_),
    .RESET_B(net320),
    .Q(\r_sample_cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5494_ (.CLK(clknet_leaf_28_clk),
    .D(_0111_),
    .RESET_B(net320),
    .Q(\r_sample_cnt[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5495_ (.CLK(clknet_leaf_30_clk),
    .D(_0112_),
    .RESET_B(net320),
    .Q(\r_sample_cnt[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5496_ (.CLK(clknet_leaf_31_clk),
    .D(_0113_),
    .RESET_B(net319),
    .Q(\r_sample_cnt[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5497_ (.CLK(clknet_leaf_31_clk),
    .D(_0114_),
    .RESET_B(net322),
    .Q(\r_sample_cnt[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5498_ (.CLK(clknet_leaf_31_clk),
    .D(_0115_),
    .RESET_B(net319),
    .Q(\r_sample_cnt[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5499_ (.CLK(clknet_leaf_31_clk),
    .D(_0116_),
    .RESET_B(net329),
    .Q(\r_sample_cnt[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5500_ (.CLK(clknet_leaf_33_clk),
    .D(_0086_),
    .RESET_B(net329),
    .Q(\r_sample_cnt[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5501_ (.CLK(clknet_leaf_31_clk),
    .D(_0087_),
    .RESET_B(net319),
    .Q(\r_sample_cnt[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5502_ (.CLK(clknet_leaf_34_clk),
    .D(_0088_),
    .RESET_B(net329),
    .Q(\r_sample_cnt[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5503_ (.CLK(clknet_leaf_26_clk),
    .D(_0089_),
    .RESET_B(net283),
    .Q(\r_sample_cnt[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5504_ (.CLK(clknet_leaf_10_clk),
    .D(_0090_),
    .RESET_B(net275),
    .Q(\r_sample_cnt[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5505_ (.CLK(clknet_leaf_10_clk),
    .D(_0091_),
    .RESET_B(net275),
    .Q(\r_sample_cnt[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5506_ (.CLK(clknet_leaf_11_clk),
    .D(_0092_),
    .RESET_B(net272),
    .Q(\r_sample_cnt[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5507_ (.CLK(clknet_leaf_11_clk),
    .D(_0093_),
    .RESET_B(net272),
    .Q(\r_sample_cnt[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5508_ (.CLK(clknet_leaf_11_clk),
    .D(_0094_),
    .RESET_B(net272),
    .Q(\r_sample_cnt[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5509_ (.CLK(clknet_leaf_11_clk),
    .D(_0095_),
    .RESET_B(net272),
    .Q(\r_sample_cnt[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5510_ (.CLK(clknet_leaf_11_clk),
    .D(_0097_),
    .RESET_B(net272),
    .Q(\r_sample_cnt[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5511_ (.CLK(clknet_leaf_11_clk),
    .D(_0098_),
    .RESET_B(net272),
    .Q(\r_sample_cnt[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5512_ (.CLK(clknet_leaf_28_clk),
    .D(_0099_),
    .RESET_B(net276),
    .Q(\r_sample_cnt[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5513_ (.CLK(clknet_leaf_28_clk),
    .D(_0100_),
    .RESET_B(net273),
    .Q(\r_sample_cnt[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5514_ (.CLK(clknet_leaf_27_clk),
    .D(_0101_),
    .RESET_B(net278),
    .Q(\r_sample_cnt[24] ));
 sky130_fd_sc_hd__dfrtp_2 _5515_ (.CLK(clknet_leaf_27_clk),
    .D(_0102_),
    .RESET_B(net281),
    .Q(\r_sample_cnt[25] ));
 sky130_fd_sc_hd__dfrtp_2 _5516_ (.CLK(clknet_leaf_28_clk),
    .D(_0103_),
    .RESET_B(net276),
    .Q(\r_sample_cnt[26] ));
 sky130_fd_sc_hd__dfrtp_2 _5517_ (.CLK(clknet_leaf_27_clk),
    .D(_0104_),
    .RESET_B(net273),
    .Q(\r_sample_cnt[27] ));
 sky130_fd_sc_hd__dfrtp_2 _5518_ (.CLK(clknet_leaf_28_clk),
    .D(_0105_),
    .RESET_B(net276),
    .Q(\r_sample_cnt[28] ));
 sky130_fd_sc_hd__dfrtp_2 _5519_ (.CLK(clknet_leaf_26_clk),
    .D(_0106_),
    .RESET_B(net283),
    .Q(\r_sample_cnt[29] ));
 sky130_fd_sc_hd__dfrtp_2 _5520_ (.CLK(clknet_leaf_26_clk),
    .D(_0108_),
    .RESET_B(net283),
    .Q(\r_sample_cnt[30] ));
 sky130_fd_sc_hd__dfrtp_2 _5521_ (.CLK(clknet_leaf_26_clk),
    .D(_0109_),
    .RESET_B(net283),
    .Q(\r_sample_cnt[31] ));
 sky130_fd_sc_hd__dfrtp_2 _5522_ (.CLK(clknet_leaf_66_clk),
    .D(_0053_),
    .RESET_B(net295),
    .Q(\r_error_cnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5523_ (.CLK(clknet_leaf_50_clk),
    .D(_0064_),
    .RESET_B(net301),
    .Q(\r_error_cnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5524_ (.CLK(clknet_leaf_50_clk),
    .D(_0075_),
    .RESET_B(net295),
    .Q(\r_error_cnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5525_ (.CLK(clknet_leaf_30_clk),
    .D(_0078_),
    .RESET_B(net318),
    .Q(\r_error_cnt[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5526_ (.CLK(clknet_leaf_29_clk),
    .D(_0079_),
    .RESET_B(net275),
    .Q(\r_error_cnt[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5527_ (.CLK(clknet_leaf_29_clk),
    .D(_0080_),
    .RESET_B(net275),
    .Q(\r_error_cnt[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5528_ (.CLK(clknet_leaf_29_clk),
    .D(_0081_),
    .RESET_B(net317),
    .Q(\r_error_cnt[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5529_ (.CLK(clknet_leaf_66_clk),
    .D(_0082_),
    .RESET_B(net296),
    .Q(\r_error_cnt[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5530_ (.CLK(clknet_leaf_66_clk),
    .D(_0083_),
    .RESET_B(net296),
    .Q(\r_error_cnt[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5531_ (.CLK(clknet_leaf_66_clk),
    .D(_0084_),
    .RESET_B(net247),
    .Q(\r_error_cnt[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5532_ (.CLK(clknet_leaf_65_clk),
    .D(_0054_),
    .RESET_B(net298),
    .Q(\r_error_cnt[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5533_ (.CLK(clknet_leaf_65_clk),
    .D(_0055_),
    .RESET_B(net298),
    .Q(\r_error_cnt[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5534_ (.CLK(clknet_leaf_67_clk),
    .D(_0056_),
    .RESET_B(net298),
    .Q(\r_error_cnt[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5535_ (.CLK(clknet_leaf_67_clk),
    .D(_0057_),
    .RESET_B(net298),
    .Q(\r_error_cnt[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5536_ (.CLK(clknet_leaf_67_clk),
    .D(_0058_),
    .RESET_B(net247),
    .Q(\r_error_cnt[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5537_ (.CLK(clknet_leaf_67_clk),
    .D(_0059_),
    .RESET_B(net247),
    .Q(\r_error_cnt[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5538_ (.CLK(clknet_leaf_9_clk),
    .D(_0060_),
    .RESET_B(net252),
    .Q(\r_error_cnt[16] ));
 sky130_fd_sc_hd__dfrtp_2 _5539_ (.CLK(clknet_leaf_9_clk),
    .D(_0061_),
    .RESET_B(net251),
    .Q(\r_error_cnt[17] ));
 sky130_fd_sc_hd__dfrtp_2 _5540_ (.CLK(clknet_leaf_11_clk),
    .D(_0062_),
    .RESET_B(net271),
    .Q(\r_error_cnt[18] ));
 sky130_fd_sc_hd__dfrtp_2 _5541_ (.CLK(clknet_leaf_11_clk),
    .D(_0063_),
    .RESET_B(net272),
    .Q(\r_error_cnt[19] ));
 sky130_fd_sc_hd__dfrtp_2 _5542_ (.CLK(clknet_leaf_13_clk),
    .D(_0065_),
    .RESET_B(net261),
    .Q(\r_error_cnt[20] ));
 sky130_fd_sc_hd__dfrtp_2 _5543_ (.CLK(clknet_leaf_13_clk),
    .D(_0066_),
    .RESET_B(net271),
    .Q(\r_error_cnt[21] ));
 sky130_fd_sc_hd__dfrtp_2 _5544_ (.CLK(clknet_leaf_11_clk),
    .D(_0067_),
    .RESET_B(net261),
    .Q(\r_error_cnt[22] ));
 sky130_fd_sc_hd__dfrtp_2 _5545_ (.CLK(clknet_leaf_12_clk),
    .D(_0068_),
    .RESET_B(net273),
    .Q(\r_error_cnt[23] ));
 sky130_fd_sc_hd__dfrtp_2 _5546_ (.CLK(clknet_leaf_12_clk),
    .D(_0069_),
    .RESET_B(net273),
    .Q(\r_error_cnt[24] ));
 sky130_fd_sc_hd__dfrtp_2 _5547_ (.CLK(clknet_leaf_11_clk),
    .D(_0070_),
    .RESET_B(net272),
    .Q(\r_error_cnt[25] ));
 sky130_fd_sc_hd__dfrtp_2 _5548_ (.CLK(clknet_leaf_12_clk),
    .D(_0071_),
    .RESET_B(net273),
    .Q(\r_error_cnt[26] ));
 sky130_fd_sc_hd__dfrtp_2 _5549_ (.CLK(clknet_leaf_12_clk),
    .D(_0072_),
    .RESET_B(net273),
    .Q(\r_error_cnt[27] ));
 sky130_fd_sc_hd__dfrtp_2 _5550_ (.CLK(clknet_leaf_27_clk),
    .D(_0073_),
    .RESET_B(net273),
    .Q(\r_error_cnt[28] ));
 sky130_fd_sc_hd__dfrtp_2 _5551_ (.CLK(clknet_leaf_23_clk),
    .D(_0074_),
    .RESET_B(net268),
    .Q(\r_error_cnt[29] ));
 sky130_fd_sc_hd__dfrtp_2 _5552_ (.CLK(clknet_leaf_27_clk),
    .D(_0076_),
    .RESET_B(net281),
    .Q(\r_error_cnt[30] ));
 sky130_fd_sc_hd__dfrtp_2 _5553_ (.CLK(clknet_leaf_23_clk),
    .D(_0077_),
    .RESET_B(net278),
    .Q(\r_error_cnt[31] ));
 sky130_fd_sc_hd__dfrtp_2 _5554_ (.CLK(clknet_leaf_29_clk),
    .D(_0000_),
    .RESET_B(net276),
    .Q(f_nack));
 sky130_fd_sc_hd__dfrtp_2 _5555_ (.CLK(clknet_leaf_29_clk),
    .D(_0002_),
    .RESET_B(net275),
    .Q(f_timeout));
 sky130_fd_sc_hd__dfrtp_2 _5556_ (.CLK(clknet_leaf_29_clk),
    .D(_0001_),
    .RESET_B(net275),
    .Q(f_range));
 sky130_fd_sc_hd__dfrtp_2 _5557_ (.CLK(clknet_leaf_52_clk),
    .D(_0003_),
    .RESET_B(net308),
    .Q(have_stats));
 sky130_fd_sc_hd__dfrtp_2 _5558_ (.CLK(clknet_leaf_53_clk),
    .D(_0021_),
    .RESET_B(net314),
    .Q(\min_q[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5559_ (.CLK(clknet_leaf_44_clk),
    .D(_0028_),
    .RESET_B(net341),
    .Q(\min_q[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5560_ (.CLK(clknet_leaf_45_clk),
    .D(_0029_),
    .RESET_B(net341),
    .Q(\min_q[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5561_ (.CLK(clknet_leaf_45_clk),
    .D(_0030_),
    .RESET_B(net341),
    .Q(\min_q[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5562_ (.CLK(clknet_leaf_46_clk),
    .D(_0031_),
    .RESET_B(net340),
    .Q(\min_q[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5563_ (.CLK(clknet_leaf_46_clk),
    .D(_0032_),
    .RESET_B(net340),
    .Q(\min_q[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5564_ (.CLK(clknet_leaf_46_clk),
    .D(_0033_),
    .RESET_B(net340),
    .Q(\min_q[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5565_ (.CLK(clknet_leaf_54_clk),
    .D(_0034_),
    .RESET_B(net315),
    .Q(\min_q[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5566_ (.CLK(clknet_leaf_54_clk),
    .D(_0035_),
    .RESET_B(net315),
    .Q(\min_q[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5567_ (.CLK(clknet_leaf_54_clk),
    .D(_0036_),
    .RESET_B(net312),
    .Q(\min_q[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5568_ (.CLK(clknet_leaf_55_clk),
    .D(_0022_),
    .RESET_B(net313),
    .Q(\min_q[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5569_ (.CLK(clknet_leaf_55_clk),
    .D(_0023_),
    .RESET_B(net313),
    .Q(\min_q[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5570_ (.CLK(clknet_leaf_55_clk),
    .D(_0024_),
    .RESET_B(net313),
    .Q(\min_q[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5571_ (.CLK(clknet_leaf_57_clk),
    .D(_0025_),
    .RESET_B(net306),
    .Q(\min_q[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5572_ (.CLK(clknet_leaf_57_clk),
    .D(_0026_),
    .RESET_B(net316),
    .Q(\min_q[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5573_ (.CLK(clknet_leaf_57_clk),
    .D(_0027_),
    .RESET_B(net303),
    .Q(\min_q[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5574_ (.CLK(clknet_leaf_53_clk),
    .D(_0005_),
    .RESET_B(net311),
    .Q(\max_q[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5575_ (.CLK(clknet_leaf_48_clk),
    .D(_0012_),
    .RESET_B(net342),
    .Q(\max_q[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5576_ (.CLK(clknet_leaf_48_clk),
    .D(_0013_),
    .RESET_B(net342),
    .Q(\max_q[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5577_ (.CLK(clknet_leaf_47_clk),
    .D(_0014_),
    .RESET_B(net342),
    .Q(\max_q[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5578_ (.CLK(clknet_leaf_47_clk),
    .D(_0015_),
    .RESET_B(net338),
    .Q(\max_q[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5579_ (.CLK(clknet_leaf_46_clk),
    .D(_0016_),
    .RESET_B(net338),
    .Q(\max_q[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5580_ (.CLK(clknet_leaf_47_clk),
    .D(_0017_),
    .RESET_B(net338),
    .Q(\max_q[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5581_ (.CLK(clknet_leaf_53_clk),
    .D(_0018_),
    .RESET_B(net311),
    .Q(\max_q[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5582_ (.CLK(clknet_leaf_52_clk),
    .D(_0019_),
    .RESET_B(net311),
    .Q(\max_q[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5583_ (.CLK(clknet_leaf_52_clk),
    .D(_0020_),
    .RESET_B(net309),
    .Q(\max_q[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5584_ (.CLK(clknet_leaf_52_clk),
    .D(_0006_),
    .RESET_B(net309),
    .Q(\max_q[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5585_ (.CLK(clknet_leaf_56_clk),
    .D(_0007_),
    .RESET_B(net310),
    .Q(\max_q[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5586_ (.CLK(clknet_leaf_56_clk),
    .D(_0008_),
    .RESET_B(net310),
    .Q(\max_q[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5587_ (.CLK(clknet_leaf_56_clk),
    .D(_0009_),
    .RESET_B(net303),
    .Q(\max_q[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5588_ (.CLK(clknet_leaf_56_clk),
    .D(_0010_),
    .RESET_B(net303),
    .Q(\max_q[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5589_ (.CLK(clknet_leaf_56_clk),
    .D(net850),
    .RESET_B(net304),
    .Q(\max_q[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5590_ (.CLK(clknet_leaf_24_clk),
    .D(_0004_),
    .RESET_B(net280),
    .Q(i2c_start));
 sky130_fd_sc_hd__dfrtp_2 _5591_ (.CLK(clknet_leaf_0_clk),
    .D(_0037_),
    .RESET_B(net210),
    .Q(\ms_div[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5592_ (.CLK(clknet_leaf_0_clk),
    .D(net689),
    .RESET_B(net211),
    .Q(\ms_div[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5593_ (.CLK(clknet_leaf_0_clk),
    .D(_0045_),
    .RESET_B(net211),
    .Q(\ms_div[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5594_ (.CLK(clknet_leaf_0_clk),
    .D(_0046_),
    .RESET_B(net211),
    .Q(\ms_div[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5595_ (.CLK(clknet_leaf_0_clk),
    .D(_0047_),
    .RESET_B(net211),
    .Q(\ms_div[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5596_ (.CLK(clknet_leaf_0_clk),
    .D(_0048_),
    .RESET_B(net211),
    .Q(\ms_div[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5597_ (.CLK(clknet_leaf_78_clk),
    .D(_0049_),
    .RESET_B(net209),
    .Q(\ms_div[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5598_ (.CLK(clknet_leaf_78_clk),
    .D(_0050_),
    .RESET_B(net209),
    .Q(\ms_div[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5599_ (.CLK(clknet_leaf_79_clk),
    .D(_0051_),
    .RESET_B(net212),
    .Q(\ms_div[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5600_ (.CLK(clknet_leaf_0_clk),
    .D(_0052_),
    .RESET_B(net211),
    .Q(\ms_div[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5601_ (.CLK(clknet_leaf_0_clk),
    .D(_0038_),
    .RESET_B(net211),
    .Q(\ms_div[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5602_ (.CLK(clknet_leaf_1_clk),
    .D(_0039_),
    .RESET_B(net211),
    .Q(\ms_div[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5603_ (.CLK(clknet_leaf_1_clk),
    .D(_0040_),
    .RESET_B(net211),
    .Q(\ms_div[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5604_ (.CLK(clknet_leaf_1_clk),
    .D(_0041_),
    .RESET_B(net212),
    .Q(\ms_div[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5605_ (.CLK(clknet_leaf_1_clk),
    .D(_0042_),
    .RESET_B(net212),
    .Q(\ms_div[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5606_ (.CLK(clknet_leaf_1_clk),
    .D(_0043_),
    .RESET_B(net212),
    .Q(\ms_div[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5607_ (.CLK(clknet_leaf_39_clk),
    .D(net359),
    .RESET_B(net348),
    .Q(tx_start));
 sky130_fd_sc_hd__dfrtp_2 _5608_ (.CLK(clknet_leaf_74_clk),
    .D(net171),
    .RESET_B(net235),
    .Q(wr_en));
 sky130_fd_sc_hd__dfrtp_2 _5609_ (.CLK(clknet_leaf_25_clk),
    .D(net101),
    .RESET_B(net283),
    .Q(rd_req));
 sky130_fd_sc_hd__dfstp_2 _5610_ (.CLK(clknet_leaf_78_clk),
    .D(net2),
    .SET_B(net208),
    .Q(\u_rx.rx_sync ));
 sky130_fd_sc_hd__dfstp_2 _5611_ (.CLK(clknet_leaf_78_clk),
    .D(net358),
    .SET_B(net212),
    .Q(\u_rx.rx_prev ));
 sky130_fd_sc_hd__dfrtp_2 _5612_ (.CLK(clknet_leaf_76_clk),
    .D(_0123_),
    .RESET_B(net214),
    .Q(rx_valid));
 sky130_fd_sc_hd__dfrtp_2 _5613_ (.CLK(clknet_leaf_40_clk),
    .D(_0724_),
    .RESET_B(net348),
    .Q(\u_tx.state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5614_ (.CLK(clknet_leaf_22_clk),
    .D(_0688_),
    .RESET_B(net269),
    .Q(\u_i2c.t[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5615_ (.CLK(clknet_leaf_22_clk),
    .D(_0695_),
    .RESET_B(net269),
    .Q(\u_i2c.t[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5616_ (.CLK(clknet_leaf_24_clk),
    .D(_0696_),
    .RESET_B(net280),
    .Q(\u_i2c.t[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5617_ (.CLK(clknet_leaf_24_clk),
    .D(_0697_),
    .RESET_B(net280),
    .Q(\u_i2c.t[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5618_ (.CLK(clknet_leaf_24_clk),
    .D(_0698_),
    .RESET_B(net280),
    .Q(\u_i2c.t[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5619_ (.CLK(clknet_leaf_24_clk),
    .D(_0699_),
    .RESET_B(net280),
    .Q(\u_i2c.t[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5620_ (.CLK(clknet_leaf_24_clk),
    .D(_0700_),
    .RESET_B(net279),
    .Q(\u_i2c.t[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5621_ (.CLK(clknet_leaf_22_clk),
    .D(_0701_),
    .RESET_B(net269),
    .Q(\u_i2c.t[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5622_ (.CLK(clknet_leaf_22_clk),
    .D(_0702_),
    .RESET_B(net269),
    .Q(\u_i2c.t[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5623_ (.CLK(clknet_leaf_21_clk),
    .D(_0703_),
    .RESET_B(net269),
    .Q(\u_i2c.t[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5624_ (.CLK(clknet_leaf_21_clk),
    .D(_0689_),
    .RESET_B(net269),
    .Q(\u_i2c.t[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5625_ (.CLK(clknet_leaf_21_clk),
    .D(_0690_),
    .RESET_B(net269),
    .Q(\u_i2c.t[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5626_ (.CLK(clknet_leaf_21_clk),
    .D(_0691_),
    .RESET_B(net263),
    .Q(\u_i2c.t[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5627_ (.CLK(clknet_leaf_21_clk),
    .D(_0692_),
    .RESET_B(net263),
    .Q(\u_i2c.t[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5628_ (.CLK(clknet_leaf_21_clk),
    .D(_0693_),
    .RESET_B(net270),
    .Q(\u_i2c.t[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5629_ (.CLK(clknet_leaf_21_clk),
    .D(_0694_),
    .RESET_B(net270),
    .Q(\u_i2c.t[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5630_ (.CLK(clknet_leaf_25_clk),
    .D(_0720_),
    .RESET_B(net280),
    .Q(\u_i2c.state[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5631_ (.CLK(clknet_leaf_25_clk),
    .D(_0721_),
    .RESET_B(net280),
    .Q(\u_i2c.state[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5632_ (.CLK(clknet_leaf_25_clk),
    .D(_0722_),
    .RESET_B(net281),
    .Q(\u_i2c.state[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5633_ (.CLK(clknet_leaf_24_clk),
    .D(_0723_),
    .RESET_B(net281),
    .Q(\u_i2c.state[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5634_ (.CLK(clknet_leaf_20_clk),
    .D(_0704_),
    .RESET_B(net270),
    .Q(\u_i2c.wd[0] ));
 sky130_fd_sc_hd__dfrtp_2 _5635_ (.CLK(clknet_leaf_19_clk),
    .D(_0711_),
    .RESET_B(net266),
    .Q(\u_i2c.wd[1] ));
 sky130_fd_sc_hd__dfrtp_2 _5636_ (.CLK(clknet_leaf_19_clk),
    .D(_0712_),
    .RESET_B(net266),
    .Q(\u_i2c.wd[2] ));
 sky130_fd_sc_hd__dfrtp_2 _5637_ (.CLK(clknet_leaf_19_clk),
    .D(_0713_),
    .RESET_B(net266),
    .Q(\u_i2c.wd[3] ));
 sky130_fd_sc_hd__dfrtp_2 _5638_ (.CLK(clknet_leaf_19_clk),
    .D(_0714_),
    .RESET_B(net265),
    .Q(\u_i2c.wd[4] ));
 sky130_fd_sc_hd__dfrtp_2 _5639_ (.CLK(clknet_leaf_16_clk),
    .D(_0715_),
    .RESET_B(net254),
    .Q(\u_i2c.wd[5] ));
 sky130_fd_sc_hd__dfrtp_2 _5640_ (.CLK(clknet_leaf_19_clk),
    .D(_0716_),
    .RESET_B(net265),
    .Q(\u_i2c.wd[6] ));
 sky130_fd_sc_hd__dfrtp_2 _5641_ (.CLK(clknet_leaf_19_clk),
    .D(_0717_),
    .RESET_B(net265),
    .Q(\u_i2c.wd[7] ));
 sky130_fd_sc_hd__dfrtp_2 _5642_ (.CLK(clknet_leaf_20_clk),
    .D(_0718_),
    .RESET_B(net265),
    .Q(\u_i2c.wd[8] ));
 sky130_fd_sc_hd__dfrtp_2 _5643_ (.CLK(clknet_leaf_19_clk),
    .D(_0719_),
    .RESET_B(net265),
    .Q(\u_i2c.wd[9] ));
 sky130_fd_sc_hd__dfrtp_2 _5644_ (.CLK(clknet_leaf_20_clk),
    .D(_0705_),
    .RESET_B(net264),
    .Q(\u_i2c.wd[10] ));
 sky130_fd_sc_hd__dfrtp_2 _5645_ (.CLK(clknet_leaf_20_clk),
    .D(_0706_),
    .RESET_B(net264),
    .Q(\u_i2c.wd[11] ));
 sky130_fd_sc_hd__dfrtp_2 _5646_ (.CLK(clknet_leaf_20_clk),
    .D(_0707_),
    .RESET_B(net264),
    .Q(\u_i2c.wd[12] ));
 sky130_fd_sc_hd__dfrtp_2 _5647_ (.CLK(clknet_leaf_20_clk),
    .D(net792),
    .RESET_B(net264),
    .Q(\u_i2c.wd[13] ));
 sky130_fd_sc_hd__dfrtp_2 _5648_ (.CLK(clknet_leaf_20_clk),
    .D(_0709_),
    .RESET_B(net264),
    .Q(\u_i2c.wd[14] ));
 sky130_fd_sc_hd__dfrtp_2 _5649_ (.CLK(clknet_leaf_21_clk),
    .D(_0710_),
    .RESET_B(net264),
    .Q(\u_i2c.wd[15] ));
 sky130_fd_sc_hd__dfrtp_2 _5650_ (.CLK(clknet_leaf_24_clk),
    .D(_0141_),
    .RESET_B(net281),
    .Q(\u_i2c.err_timeout_r ));
 sky130_fd_sc_hd__dfrtp_2 _5651_ (.CLK(clknet_leaf_27_clk),
    .D(net166),
    .RESET_B(net281),
    .Q(i2c_done));
 sky130_fd_sc_hd__dfrtp_2 _5652_ (.CLK(clknet_leaf_8_clk),
    .D(_0138_),
    .RESET_B(net252),
    .Q(alarm_latch_hi));
 sky130_fd_sc_hd__dfrtp_2 _5653_ (.CLK(clknet_leaf_69_clk),
    .D(_0139_),
    .RESET_B(net235),
    .Q(alarm_latch_lo));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_0_0_clk (.A(clknet_0_clk),
    .X(clknet_4_0_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_10_0_clk (.A(clknet_0_clk),
    .X(clknet_4_10_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_11_0_clk (.A(clknet_0_clk),
    .X(clknet_4_11_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_12_0_clk (.A(clknet_0_clk),
    .X(clknet_4_12_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_13_0_clk (.A(clknet_0_clk),
    .X(clknet_4_13_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_14_0_clk (.A(clknet_0_clk),
    .X(clknet_4_14_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_15_0_clk (.A(clknet_0_clk),
    .X(clknet_4_15_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_1_0_clk (.A(clknet_0_clk),
    .X(clknet_4_1_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_2_0_clk (.A(clknet_0_clk),
    .X(clknet_4_2_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_3_0_clk (.A(clknet_0_clk),
    .X(clknet_4_3_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_4_0_clk (.A(clknet_0_clk),
    .X(clknet_4_4_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_5_0_clk (.A(clknet_0_clk),
    .X(clknet_4_5_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_6_0_clk (.A(clknet_0_clk),
    .X(clknet_4_6_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_7_0_clk (.A(clknet_0_clk),
    .X(clknet_4_7_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_8_0_clk (.A(clknet_0_clk),
    .X(clknet_4_8_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_9_0_clk (.A(clknet_0_clk),
    .X(clknet_4_9_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_0_clk (.A(clknet_4_0_0_clk),
    .X(clknet_leaf_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_10_clk (.A(clknet_4_6_0_clk),
    .X(clknet_leaf_10_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_11_clk (.A(clknet_4_6_0_clk),
    .X(clknet_leaf_11_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_12_clk (.A(clknet_4_7_0_clk),
    .X(clknet_leaf_12_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_13_clk (.A(clknet_4_6_0_clk),
    .X(clknet_leaf_13_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_14_clk (.A(clknet_4_4_0_clk),
    .X(clknet_leaf_14_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_15_clk (.A(clknet_4_4_0_clk),
    .X(clknet_leaf_15_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_16_clk (.A(clknet_4_4_0_clk),
    .X(clknet_leaf_16_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_17_clk (.A(clknet_4_7_0_clk),
    .X(clknet_leaf_17_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_18_clk (.A(clknet_4_5_0_clk),
    .X(clknet_leaf_18_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_19_clk (.A(clknet_4_5_0_clk),
    .X(clknet_leaf_19_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_1_clk (.A(clknet_4_1_0_clk),
    .X(clknet_leaf_1_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_20_clk (.A(clknet_4_5_0_clk),
    .X(clknet_leaf_20_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_21_clk (.A(clknet_4_5_0_clk),
    .X(clknet_leaf_21_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_22_clk (.A(clknet_4_5_0_clk),
    .X(clknet_leaf_22_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_23_clk (.A(clknet_4_7_0_clk),
    .X(clknet_leaf_23_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_24_clk (.A(clknet_4_7_0_clk),
    .X(clknet_leaf_24_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_25_clk (.A(clknet_4_13_0_clk),
    .X(clknet_leaf_25_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_26_clk (.A(clknet_4_12_0_clk),
    .X(clknet_leaf_26_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_27_clk (.A(clknet_4_7_0_clk),
    .X(clknet_leaf_27_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_28_clk (.A(clknet_4_12_0_clk),
    .X(clknet_leaf_28_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_29_clk (.A(clknet_4_12_0_clk),
    .X(clknet_leaf_29_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_2_clk (.A(clknet_4_1_0_clk),
    .X(clknet_leaf_2_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_30_clk (.A(clknet_4_12_0_clk),
    .X(clknet_leaf_30_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_31_clk (.A(clknet_4_12_0_clk),
    .X(clknet_leaf_31_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_32_clk (.A(clknet_4_14_0_clk),
    .X(clknet_leaf_32_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_33_clk (.A(clknet_4_13_0_clk),
    .X(clknet_leaf_33_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_34_clk (.A(clknet_4_13_0_clk),
    .X(clknet_leaf_34_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_35_clk (.A(clknet_4_13_0_clk),
    .X(clknet_leaf_35_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_36_clk (.A(clknet_4_13_0_clk),
    .X(clknet_leaf_36_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_37_clk (.A(clknet_4_15_0_clk),
    .X(clknet_leaf_37_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_38_clk (.A(clknet_4_14_0_clk),
    .X(clknet_leaf_38_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_39_clk (.A(clknet_4_15_0_clk),
    .X(clknet_leaf_39_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_3_clk (.A(clknet_4_1_0_clk),
    .X(clknet_leaf_3_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_40_clk (.A(clknet_4_15_0_clk),
    .X(clknet_leaf_40_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_41_clk (.A(clknet_4_15_0_clk),
    .X(clknet_leaf_41_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_42_clk (.A(clknet_4_15_0_clk),
    .X(clknet_leaf_42_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_43_clk (.A(clknet_4_14_0_clk),
    .X(clknet_leaf_43_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_44_clk (.A(clknet_4_14_0_clk),
    .X(clknet_leaf_44_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_45_clk (.A(clknet_4_14_0_clk),
    .X(clknet_leaf_45_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_46_clk (.A(clknet_4_11_0_clk),
    .X(clknet_leaf_46_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_47_clk (.A(clknet_4_11_0_clk),
    .X(clknet_leaf_47_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_48_clk (.A(clknet_4_11_0_clk),
    .X(clknet_leaf_48_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_49_clk (.A(clknet_4_9_0_clk),
    .X(clknet_leaf_49_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_4_clk (.A(clknet_4_1_0_clk),
    .X(clknet_leaf_4_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_50_clk (.A(clknet_4_9_0_clk),
    .X(clknet_leaf_50_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_51_clk (.A(clknet_4_9_0_clk),
    .X(clknet_leaf_51_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_52_clk (.A(clknet_4_10_0_clk),
    .X(clknet_leaf_52_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_53_clk (.A(clknet_4_11_0_clk),
    .X(clknet_leaf_53_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_54_clk (.A(clknet_4_11_0_clk),
    .X(clknet_leaf_54_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_55_clk (.A(clknet_4_10_0_clk),
    .X(clknet_leaf_55_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_56_clk (.A(clknet_4_10_0_clk),
    .X(clknet_leaf_56_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_57_clk (.A(clknet_4_10_0_clk),
    .X(clknet_leaf_57_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_58_clk (.A(clknet_4_10_0_clk),
    .X(clknet_leaf_58_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_59_clk (.A(clknet_4_8_0_clk),
    .X(clknet_leaf_59_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_5_clk (.A(clknet_4_4_0_clk),
    .X(clknet_leaf_5_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_60_clk (.A(clknet_4_8_0_clk),
    .X(clknet_leaf_60_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_61_clk (.A(clknet_4_8_0_clk),
    .X(clknet_leaf_61_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_62_clk (.A(clknet_4_8_0_clk),
    .X(clknet_leaf_62_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_63_clk (.A(clknet_4_8_0_clk),
    .X(clknet_leaf_63_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_64_clk (.A(clknet_4_9_0_clk),
    .X(clknet_leaf_64_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_65_clk (.A(clknet_4_9_0_clk),
    .X(clknet_leaf_65_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_66_clk (.A(clknet_4_3_0_clk),
    .X(clknet_leaf_66_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_67_clk (.A(clknet_4_3_0_clk),
    .X(clknet_leaf_67_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_68_clk (.A(clknet_4_3_0_clk),
    .X(clknet_leaf_68_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_69_clk (.A(clknet_4_3_0_clk),
    .X(clknet_leaf_69_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_6_clk (.A(clknet_4_4_0_clk),
    .X(clknet_leaf_6_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_70_clk (.A(clknet_4_2_0_clk),
    .X(clknet_leaf_70_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_71_clk (.A(clknet_4_2_0_clk),
    .X(clknet_leaf_71_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_72_clk (.A(clknet_4_2_0_clk),
    .X(clknet_leaf_72_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_73_clk (.A(clknet_4_2_0_clk),
    .X(clknet_leaf_73_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_74_clk (.A(clknet_4_2_0_clk),
    .X(clknet_leaf_74_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_75_clk (.A(clknet_4_1_0_clk),
    .X(clknet_leaf_75_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_76_clk (.A(clknet_4_0_0_clk),
    .X(clknet_leaf_76_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_77_clk (.A(clknet_4_0_0_clk),
    .X(clknet_leaf_77_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_78_clk (.A(clknet_4_0_0_clk),
    .X(clknet_leaf_78_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_79_clk (.A(clknet_4_0_0_clk),
    .X(clknet_leaf_79_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_7_clk (.A(clknet_4_6_0_clk),
    .X(clknet_leaf_7_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_8_clk (.A(clknet_4_3_0_clk),
    .X(clknet_leaf_8_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_leaf_9_clk (.A(clknet_4_6_0_clk),
    .X(clknet_leaf_9_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload0 (.A(clknet_leaf_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload1 (.A(clknet_leaf_76_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload10 (.A(clknet_leaf_69_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload11 (.A(clknet_leaf_5_clk));
 sky130_fd_sc_hd__clkinv_2 clkload12 (.A(clknet_leaf_14_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload13 (.A(clknet_leaf_15_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload14 (.A(clknet_leaf_18_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload15 (.A(clknet_leaf_20_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload16 (.A(clknet_leaf_22_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload17 (.A(clknet_leaf_7_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload18 (.A(clknet_leaf_10_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload19 (.A(clknet_leaf_12_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload2 (.A(clknet_leaf_77_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload20 (.A(clknet_leaf_17_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload21 (.A(clknet_leaf_27_clk));
 sky130_fd_sc_hd__clkinv_2 clkload22 (.A(clknet_leaf_59_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload23 (.A(clknet_leaf_60_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload24 (.A(clknet_leaf_61_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload25 (.A(clknet_leaf_63_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload26 (.A(clknet_leaf_49_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload27 (.A(clknet_leaf_50_clk));
 sky130_fd_sc_hd__bufinv_16 clkload28 (.A(clknet_leaf_51_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload29 (.A(clknet_leaf_64_clk));
 sky130_fd_sc_hd__inv_6 clkload3 (.A(clknet_leaf_79_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload30 (.A(clknet_leaf_55_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload31 (.A(clknet_leaf_56_clk));
 sky130_fd_sc_hd__clkinv_2 clkload32 (.A(clknet_leaf_57_clk));
 sky130_fd_sc_hd__clkinv_2 clkload33 (.A(clknet_leaf_58_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload34 (.A(clknet_leaf_53_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload35 (.A(clknet_leaf_54_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload36 (.A(clknet_leaf_26_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload37 (.A(clknet_leaf_29_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload38 (.A(clknet_leaf_30_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload39 (.A(clknet_leaf_31_clk));
 sky130_fd_sc_hd__clkinv_2 clkload4 (.A(clknet_leaf_2_clk));
 sky130_fd_sc_hd__clkinv_2 clkload40 (.A(clknet_leaf_25_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload41 (.A(clknet_leaf_34_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload42 (.A(clknet_leaf_35_clk));
 sky130_fd_sc_hd__clkinv_2 clkload43 (.A(clknet_leaf_45_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload44 (.A(clknet_leaf_40_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload45 (.A(clknet_leaf_41_clk));
 sky130_fd_sc_hd__bufinv_16 clkload46 (.A(clknet_leaf_42_clk));
 sky130_fd_sc_hd__clkinvlp_4 clkload5 (.A(clknet_leaf_3_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload6 (.A(clknet_leaf_70_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload7 (.A(clknet_leaf_72_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload8 (.A(clknet_leaf_66_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload9 (.A(clknet_leaf_67_clk));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout10 (.A(net11),
    .X(net10));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout103 (.A(net104),
    .X(net103));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout104 (.A(_0819_),
    .X(net104));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout105 (.A(net106),
    .X(net105));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout106 (.A(_0817_),
    .X(net106));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout107 (.A(net108),
    .X(net107));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout108 (.A(net109),
    .X(net108));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout109 (.A(_0817_),
    .X(net109));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout11 (.A(_2175_),
    .X(net11));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout110 (.A(net111),
    .X(net110));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout111 (.A(net112),
    .X(net111));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout112 (.A(_0816_),
    .X(net112));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout114 (.A(_2312_),
    .X(net114));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout116 (.A(net121),
    .X(net116));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout118 (.A(net120),
    .X(net118));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout119 (.A(net121),
    .X(net119));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout121 (.A(_2282_),
    .X(net121));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout122 (.A(net124),
    .X(net122));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout123 (.A(_2280_),
    .X(net123));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout125 (.A(_2280_),
    .X(net125));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout127 (.A(net128),
    .X(net127));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout128 (.A(_2278_),
    .X(net128));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout129 (.A(net131),
    .X(net129));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout131 (.A(_2278_),
    .X(net131));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout132 (.A(net134),
    .X(net132));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout133 (.A(net134),
    .X(net133));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout134 (.A(_2277_),
    .X(net134));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout135 (.A(net136),
    .X(net135));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout136 (.A(_2276_),
    .X(net136));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout137 (.A(_2276_),
    .X(net137));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout138 (.A(_2276_),
    .X(net138));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout139 (.A(_2275_),
    .X(net139));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout14 (.A(net15),
    .X(net14));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout140 (.A(_2275_),
    .X(net140));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout141 (.A(_2274_),
    .X(net141));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout142 (.A(_2274_),
    .X(net142));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout143 (.A(_2271_),
    .X(net143));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout144 (.A(_2271_),
    .X(net144));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout146 (.A(_2268_),
    .X(net146));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout147 (.A(_2268_),
    .X(net147));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout149 (.A(net150),
    .X(net149));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout15 (.A(net16),
    .X(net15));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout150 (.A(_2259_),
    .X(net150));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout151 (.A(_2259_),
    .X(net151));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout152 (.A(_2259_),
    .X(net152));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout153 (.A(net156),
    .X(net153));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout154 (.A(net155),
    .X(net154));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout155 (.A(net156),
    .X(net155));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout156 (.A(_2223_),
    .X(net156));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout157 (.A(net159),
    .X(net157));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout158 (.A(net159),
    .X(net158));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout159 (.A(net160),
    .X(net159));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout16 (.A(_2176_),
    .X(net16));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout160 (.A(_2177_),
    .X(net160));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout162 (.A(net163),
    .X(net162));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout163 (.A(_1720_),
    .X(net163));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout165 (.A(_0893_),
    .X(net165));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout166 (.A(_0140_),
    .X(net166));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout167 (.A(_0140_),
    .X(net167));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout168 (.A(net170),
    .X(net168));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout17 (.A(_2107_),
    .X(net17));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout170 (.A(_0118_),
    .X(net170));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout171 (.A(net174),
    .X(net171));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout173 (.A(net175),
    .X(net173));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout174 (.A(_0118_),
    .X(net174));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout178 (.A(_1875_),
    .X(net178));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout179 (.A(_1260_),
    .X(net179));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout18 (.A(_2107_),
    .X(net18));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout180 (.A(net181),
    .X(net180));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout181 (.A(net184),
    .X(net181));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout182 (.A(net183),
    .X(net182));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout183 (.A(net184),
    .X(net183));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout184 (.A(_0900_),
    .X(net184));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout186 (.A(net187),
    .X(net186));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout187 (.A(_0767_),
    .X(net187));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout188 (.A(_0742_),
    .X(net188));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout189 (.A(_0741_),
    .X(net189));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout19 (.A(_1221_),
    .X(net19));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout190 (.A(_0739_),
    .X(net190));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout191 (.A(_0738_),
    .X(net191));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout192 (.A(_0737_),
    .X(net192));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout193 (.A(_0736_),
    .X(net193));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout194 (.A(_0735_),
    .X(net194));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout195 (.A(_0733_),
    .X(net195));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout196 (.A(_0731_),
    .X(net196));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout197 (.A(_0730_),
    .X(net197));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout198 (.A(_0727_),
    .X(net198));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout199 (.A(_0727_),
    .X(net199));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout20 (.A(_1221_),
    .X(net20));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout200 (.A(\u_tx.state[0] ),
    .X(net200));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout201 (.A(ema_valid),
    .X(net201));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout202 (.A(\resp_idx[1] ),
    .X(net202));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout203 (.A(net204),
    .X(net203));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout204 (.A(\resp_idx[0] ),
    .X(net204));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout205 (.A(net206),
    .X(net205));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout206 (.A(\ema_y[15] ),
    .X(net206));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout207 (.A(\ema_y[6] ),
    .X(net207));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout208 (.A(net212),
    .X(net208));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout21 (.A(_1155_),
    .X(net21));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout210 (.A(net212),
    .X(net210));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout212 (.A(net253),
    .X(net212));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout213 (.A(net218),
    .X(net213));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout215 (.A(net218),
    .X(net215));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout216 (.A(net218),
    .X(net216));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout218 (.A(net253),
    .X(net218));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout219 (.A(net229),
    .X(net219));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout221 (.A(net229),
    .X(net221));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout223 (.A(net227),
    .X(net223));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout225 (.A(net227),
    .X(net225));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout227 (.A(net229),
    .X(net227));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout229 (.A(net253),
    .X(net229));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout23 (.A(net24),
    .X(net23));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout230 (.A(net235),
    .X(net230));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout232 (.A(net235),
    .X(net232));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout233 (.A(net235),
    .X(net233));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout235 (.A(net253),
    .X(net235));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout236 (.A(net238),
    .X(net236));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout238 (.A(net253),
    .X(net238));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout239 (.A(net253),
    .X(net239));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout24 (.A(_1218_),
    .X(net24));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout241 (.A(net243),
    .X(net241));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout243 (.A(net252),
    .X(net243));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout245 (.A(net252),
    .X(net245));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout247 (.A(net252),
    .X(net247));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout248 (.A(net251),
    .X(net248));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout25 (.A(_1218_),
    .X(net25));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout250 (.A(net251),
    .X(net250));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout251 (.A(net253),
    .X(net251));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout253 (.A(net357),
    .X(net253));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout254 (.A(net256),
    .X(net254));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout256 (.A(net286),
    .X(net256));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout258 (.A(net260),
    .X(net258));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout26 (.A(_1218_),
    .X(net26));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout260 (.A(net286),
    .X(net260));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout262 (.A(net286),
    .X(net262));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout263 (.A(net270),
    .X(net263));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout265 (.A(net270),
    .X(net265));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout267 (.A(net270),
    .X(net267));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout269 (.A(net270),
    .X(net269));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout27 (.A(net28),
    .X(net27));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout270 (.A(net286),
    .X(net270));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout271 (.A(net285),
    .X(net271));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout273 (.A(net285),
    .X(net273));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout274 (.A(net285),
    .X(net274));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout276 (.A(net285),
    .X(net276));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout277 (.A(net281),
    .X(net277));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout279 (.A(net281),
    .X(net279));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout28 (.A(_1145_),
    .X(net28));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout281 (.A(net284),
    .X(net281));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout282 (.A(net285),
    .X(net282));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout284 (.A(net286),
    .X(net284));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout286 (.A(net357),
    .X(net286));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout287 (.A(net294),
    .X(net287));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout289 (.A(net294),
    .X(net289));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout29 (.A(net30),
    .X(net29));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout291 (.A(net294),
    .X(net291));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout293 (.A(net294),
    .X(net293));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout294 (.A(net357),
    .X(net294));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout295 (.A(net297),
    .X(net295));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout297 (.A(net301),
    .X(net297));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout299 (.A(net301),
    .X(net299));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout30 (.A(_0898_),
    .X(net30));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout301 (.A(net357),
    .X(net301));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout302 (.A(net304),
    .X(net302));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout304 (.A(net316),
    .X(net304));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout305 (.A(net316),
    .X(net305));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout307 (.A(net311),
    .X(net307));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout309 (.A(net316),
    .X(net309));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout31 (.A(_0842_),
    .X(net31));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout311 (.A(net316),
    .X(net311));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout312 (.A(net315),
    .X(net312));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout314 (.A(net316),
    .X(net314));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout316 (.A(net357),
    .X(net316));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout317 (.A(net356),
    .X(net317));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout319 (.A(net356),
    .X(net319));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout321 (.A(net324),
    .X(net321));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout323 (.A(net356),
    .X(net323));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout325 (.A(net328),
    .X(net325));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout327 (.A(net328),
    .X(net327));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout328 (.A(net334),
    .X(net328));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout330 (.A(net334),
    .X(net330));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout332 (.A(net334),
    .X(net332));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout334 (.A(net356),
    .X(net334));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout335 (.A(net337),
    .X(net335));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout337 (.A(net342),
    .X(net337));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout339 (.A(net342),
    .X(net339));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout34 (.A(_2393_),
    .X(net34));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout341 (.A(net342),
    .X(net341));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout342 (.A(net356),
    .X(net342));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout343 (.A(net355),
    .X(net343));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout345 (.A(net355),
    .X(net345));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout346 (.A(net355),
    .X(net346));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout348 (.A(net355),
    .X(net348));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout349 (.A(net354),
    .X(net349));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout35 (.A(_1730_),
    .X(net35));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout351 (.A(net354),
    .X(net351));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout353 (.A(net355),
    .X(net353));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout355 (.A(net356),
    .X(net355));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout356 (.A(net357),
    .X(net356));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout357 (.A(net1),
    .X(net357));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout36 (.A(net42),
    .X(net36));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout37 (.A(net42),
    .X(net37));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout38 (.A(net42),
    .X(net38));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout39 (.A(net42),
    .X(net39));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout40 (.A(net42),
    .X(net40));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout41 (.A(net42),
    .X(net41));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout42 (.A(_1452_),
    .X(net42));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout43 (.A(net44),
    .X(net43));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout44 (.A(_1366_),
    .X(net44));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout45 (.A(net50),
    .X(net45));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout47 (.A(net48),
    .X(net47));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout48 (.A(net50),
    .X(net48));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout50 (.A(_2224_),
    .X(net50));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout51 (.A(_2220_),
    .X(net51));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout52 (.A(_2220_),
    .X(net52));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout53 (.A(_2191_),
    .X(net53));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout54 (.A(_2185_),
    .X(net54));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout55 (.A(net57),
    .X(net55));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout56 (.A(net57),
    .X(net56));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout57 (.A(net58),
    .X(net57));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout58 (.A(_2179_),
    .X(net58));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout59 (.A(_1728_),
    .X(net59));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout60 (.A(_1728_),
    .X(net60));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout61 (.A(net62),
    .X(net61));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout62 (.A(_1722_),
    .X(net62));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout63 (.A(_1434_),
    .X(net63));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout64 (.A(_1434_),
    .X(net64));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout65 (.A(net67),
    .X(net65));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout66 (.A(net73),
    .X(net66));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout68 (.A(net73),
    .X(net68));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout69 (.A(net70),
    .X(net69));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout70 (.A(net73),
    .X(net70));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout71 (.A(net73),
    .X(net71));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout72 (.A(net73),
    .X(net72));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout73 (.A(_1158_),
    .X(net73));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout74 (.A(_1157_),
    .X(net74));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout75 (.A(_1157_),
    .X(net75));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout76 (.A(net79),
    .X(net76));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout77 (.A(net79),
    .X(net77));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout78 (.A(net79),
    .X(net78));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout79 (.A(_0910_),
    .X(net79));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout81 (.A(net82),
    .X(net81));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout82 (.A(_0907_),
    .X(net82));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout83 (.A(_0906_),
    .X(net83));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout85 (.A(_0818_),
    .X(net85));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout86 (.A(net87),
    .X(net86));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout87 (.A(_0818_),
    .X(net87));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout88 (.A(_2281_),
    .X(net88));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout89 (.A(_2281_),
    .X(net89));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout9 (.A(net11),
    .X(net9));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout90 (.A(_2265_),
    .X(net90));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout91 (.A(_2265_),
    .X(net91));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout92 (.A(_2202_),
    .X(net92));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout93 (.A(_2202_),
    .X(net93));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout94 (.A(net95),
    .X(net94));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout95 (.A(net96),
    .X(net95));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout96 (.A(net97),
    .X(net96));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout97 (.A(_1148_),
    .X(net97));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout98 (.A(_0862_),
    .X(net98));
 sky130_fd_sc_hd__dlygate4sd3_1 hold358 (.A(\u_rx.rx_sync ),
    .X(net358));
 sky130_fd_sc_hd__dlygate4sd3_1 hold359 (.A(\resp_st[2] ),
    .X(net359));
 sky130_fd_sc_hd__dlygate4sd3_1 hold360 (.A(\u_i2c.temp_lo[4] ),
    .X(net360));
 sky130_fd_sc_hd__dlygate4sd3_1 hold361 (.A(_0280_),
    .X(net361));
 sky130_fd_sc_hd__dlygate4sd3_1 hold362 (.A(\qstate[4] ),
    .X(net362));
 sky130_fd_sc_hd__dlygate4sd3_1 hold363 (.A(\tx_data[2] ),
    .X(net363));
 sky130_fd_sc_hd__dlygate4sd3_1 hold364 (.A(\tx_data[6] ),
    .X(net364));
 sky130_fd_sc_hd__dlygate4sd3_1 hold365 (.A(\u_i2c.temp_hi[5] ),
    .X(net365));
 sky130_fd_sc_hd__dlygate4sd3_1 hold366 (.A(\tx_data[7] ),
    .X(net366));
 sky130_fd_sc_hd__dlygate4sd3_1 hold367 (.A(\u_i2c.temp_hi[4] ),
    .X(net367));
 sky130_fd_sc_hd__dlygate4sd3_1 hold368 (.A(\tx_data[5] ),
    .X(net368));
 sky130_fd_sc_hd__dlygate4sd3_1 hold369 (.A(\i2c_addr[5] ),
    .X(net369));
 sky130_fd_sc_hd__dlygate4sd3_1 hold370 (.A(_0440_),
    .X(net370));
 sky130_fd_sc_hd__dlygate4sd3_1 hold371 (.A(\tx_data[1] ),
    .X(net371));
 sky130_fd_sc_hd__dlygate4sd3_1 hold372 (.A(\i2c_addr[0] ),
    .X(net372));
 sky130_fd_sc_hd__dlygate4sd3_1 hold373 (.A(_0435_),
    .X(net373));
 sky130_fd_sc_hd__dlygate4sd3_1 hold374 (.A(\i2c_addr[2] ),
    .X(net374));
 sky130_fd_sc_hd__dlygate4sd3_1 hold375 (.A(_0437_),
    .X(net375));
 sky130_fd_sc_hd__dlygate4sd3_1 hold376 (.A(\u_rx.shreg[4] ),
    .X(net376));
 sky130_fd_sc_hd__dlygate4sd3_1 hold377 (.A(_0338_),
    .X(net377));
 sky130_fd_sc_hd__dlygate4sd3_1 hold378 (.A(\u_rx.shreg[0] ),
    .X(net378));
 sky130_fd_sc_hd__dlygate4sd3_1 hold379 (.A(_0327_),
    .X(net379));
 sky130_fd_sc_hd__dlygate4sd3_1 hold380 (.A(\i2c_addr[3] ),
    .X(net380));
 sky130_fd_sc_hd__dlygate4sd3_1 hold381 (.A(\i2c_addr[4] ),
    .X(net381));
 sky130_fd_sc_hd__dlygate4sd3_1 hold382 (.A(_0439_),
    .X(net382));
 sky130_fd_sc_hd__dlygate4sd3_1 hold383 (.A(\tx_data[3] ),
    .X(net383));
 sky130_fd_sc_hd__dlygate4sd3_1 hold384 (.A(\tx_data[0] ),
    .X(net384));
 sky130_fd_sc_hd__dlygate4sd3_1 hold385 (.A(\i2c_addr[6] ),
    .X(net385));
 sky130_fd_sc_hd__dlygate4sd3_1 hold386 (.A(\br_data[9] ),
    .X(net386));
 sky130_fd_sc_hd__dlygate4sd3_1 hold387 (.A(\br_addr[5] ),
    .X(net387));
 sky130_fd_sc_hd__dlygate4sd3_1 hold388 (.A(_0210_),
    .X(net388));
 sky130_fd_sc_hd__dlygate4sd3_1 hold389 (.A(\tx_data[4] ),
    .X(net389));
 sky130_fd_sc_hd__dlygate4sd3_1 hold390 (.A(\i2c_addr[1] ),
    .X(net390));
 sky130_fd_sc_hd__dlygate4sd3_1 hold391 (.A(_0436_),
    .X(net391));
 sky130_fd_sc_hd__dlygate4sd3_1 hold392 (.A(\i2c_retry[6] ),
    .X(net392));
 sky130_fd_sc_hd__dlygate4sd3_1 hold393 (.A(_0448_),
    .X(net393));
 sky130_fd_sc_hd__dlygate4sd3_1 hold394 (.A(\u_rx.shreg[6] ),
    .X(net394));
 sky130_fd_sc_hd__dlygate4sd3_1 hold395 (.A(\i2c_retry[7] ),
    .X(net395));
 sky130_fd_sc_hd__dlygate4sd3_1 hold396 (.A(_0449_),
    .X(net396));
 sky130_fd_sc_hd__dlygate4sd3_1 hold397 (.A(\i2c_retry[0] ),
    .X(net397));
 sky130_fd_sc_hd__dlygate4sd3_1 hold398 (.A(_0442_),
    .X(net398));
 sky130_fd_sc_hd__dlygate4sd3_1 hold399 (.A(\i2c_timeout[0] ),
    .X(net399));
 sky130_fd_sc_hd__dlygate4sd3_1 hold400 (.A(_0450_),
    .X(net400));
 sky130_fd_sc_hd__dlygate4sd3_1 hold401 (.A(\i2c_retry[3] ),
    .X(net401));
 sky130_fd_sc_hd__dlygate4sd3_1 hold402 (.A(_0445_),
    .X(net402));
 sky130_fd_sc_hd__dlygate4sd3_1 hold403 (.A(\i2c_retry[1] ),
    .X(net403));
 sky130_fd_sc_hd__dlygate4sd3_1 hold404 (.A(\i2c_retry[4] ),
    .X(net404));
 sky130_fd_sc_hd__dlygate4sd3_1 hold405 (.A(_0446_),
    .X(net405));
 sky130_fd_sc_hd__dlygate4sd3_1 hold406 (.A(\u_rx.shreg[3] ),
    .X(net406));
 sky130_fd_sc_hd__dlygate4sd3_1 hold407 (.A(\i2c_retry[5] ),
    .X(net407));
 sky130_fd_sc_hd__dlygate4sd3_1 hold408 (.A(_0447_),
    .X(net408));
 sky130_fd_sc_hd__dlygate4sd3_1 hold409 (.A(\u_i2c.bit_idx[3] ),
    .X(net409));
 sky130_fd_sc_hd__dlygate4sd3_1 hold410 (.A(\i2c_retry[2] ),
    .X(net410));
 sky130_fd_sc_hd__dlygate4sd3_1 hold411 (.A(_0444_),
    .X(net411));
 sky130_fd_sc_hd__dlygate4sd3_1 hold412 (.A(\u_i2c.temp_lo[6] ),
    .X(net412));
 sky130_fd_sc_hd__dlygate4sd3_1 hold413 (.A(_0282_),
    .X(net413));
 sky130_fd_sc_hd__dlygate4sd3_1 hold414 (.A(\u_i2c.state[3] ),
    .X(net414));
 sky130_fd_sc_hd__dlygate4sd3_1 hold415 (.A(\u_i2c.temp_hi[6] ),
    .X(net415));
 sky130_fd_sc_hd__dlygate4sd3_1 hold416 (.A(\r_i2c_cfg[27] ),
    .X(net416));
 sky130_fd_sc_hd__dlygate4sd3_1 hold417 (.A(_0453_),
    .X(net417));
 sky130_fd_sc_hd__dlygate4sd3_1 hold418 (.A(\u_rx.shreg[5] ),
    .X(net418));
 sky130_fd_sc_hd__dlygate4sd3_1 hold419 (.A(\br_data[7] ),
    .X(net419));
 sky130_fd_sc_hd__dlygate4sd3_1 hold420 (.A(\br_data[23] ),
    .X(net420));
 sky130_fd_sc_hd__dlygate4sd3_1 hold421 (.A(\br_data[21] ),
    .X(net421));
 sky130_fd_sc_hd__dlygate4sd3_1 hold422 (.A(_0677_),
    .X(net422));
 sky130_fd_sc_hd__dlygate4sd3_1 hold423 (.A(\br_data[10] ),
    .X(net423));
 sky130_fd_sc_hd__dlygate4sd3_1 hold424 (.A(\i2c_timeout[4] ),
    .X(net424));
 sky130_fd_sc_hd__dlygate4sd3_1 hold425 (.A(_0454_),
    .X(net425));
 sky130_fd_sc_hd__dlygate4sd3_1 hold426 (.A(\br_data[20] ),
    .X(net426));
 sky130_fd_sc_hd__dlygate4sd3_1 hold427 (.A(_0676_),
    .X(net427));
 sky130_fd_sc_hd__dlygate4sd3_1 hold428 (.A(\u_rx.data[5] ),
    .X(net428));
 sky130_fd_sc_hd__dlygate4sd3_1 hold429 (.A(_0332_),
    .X(net429));
 sky130_fd_sc_hd__dlygate4sd3_1 hold430 (.A(\r_temp_filtered[5] ),
    .X(net430));
 sky130_fd_sc_hd__dlygate4sd3_1 hold431 (.A(\r_temp_filtered[4] ),
    .X(net431));
 sky130_fd_sc_hd__dlygate4sd3_1 hold432 (.A(\br_data[0] ),
    .X(net432));
 sky130_fd_sc_hd__dlygate4sd3_1 hold433 (.A(\i2c_timeout[1] ),
    .X(net433));
 sky130_fd_sc_hd__dlygate4sd3_1 hold434 (.A(_0451_),
    .X(net434));
 sky130_fd_sc_hd__dlygate4sd3_1 hold435 (.A(\r_temp_filtered[1] ),
    .X(net435));
 sky130_fd_sc_hd__dlygate4sd3_1 hold436 (.A(\r_temp_max[1] ),
    .X(net436));
 sky130_fd_sc_hd__dlygate4sd3_1 hold437 (.A(\r_temp_max[12] ),
    .X(net437));
 sky130_fd_sc_hd__dlygate4sd3_1 hold438 (.A(\r_temp_filtered[14] ),
    .X(net438));
 sky130_fd_sc_hd__dlygate4sd3_1 hold439 (.A(\i2c_timeout[5] ),
    .X(net439));
 sky130_fd_sc_hd__dlygate4sd3_1 hold440 (.A(\r_temp_max[4] ),
    .X(net440));
 sky130_fd_sc_hd__dlygate4sd3_1 hold441 (.A(\r_temp_max[5] ),
    .X(net441));
 sky130_fd_sc_hd__dlygate4sd3_1 hold442 (.A(\resp_st[1] ),
    .X(net442));
 sky130_fd_sc_hd__dlygate4sd3_1 hold443 (.A(\r_temp_filtered[2] ),
    .X(net443));
 sky130_fd_sc_hd__dlygate4sd3_1 hold444 (.A(\r_temp_filtered[8] ),
    .X(net444));
 sky130_fd_sc_hd__dlygate4sd3_1 hold445 (.A(\r_temp_filtered[3] ),
    .X(net445));
 sky130_fd_sc_hd__dlygate4sd3_1 hold446 (.A(\r_temp_filtered[12] ),
    .X(net446));
 sky130_fd_sc_hd__dlygate4sd3_1 hold447 (.A(\u_ema.acc[1] ),
    .X(net447));
 sky130_fd_sc_hd__dlygate4sd3_1 hold448 (.A(\u_i2c.temp_hi[3] ),
    .X(net448));
 sky130_fd_sc_hd__dlygate4sd3_1 hold449 (.A(\r_temp_max[10] ),
    .X(net449));
 sky130_fd_sc_hd__dlygate4sd3_1 hold450 (.A(\r_temp_max[8] ),
    .X(net450));
 sky130_fd_sc_hd__dlygate4sd3_1 hold451 (.A(\r_temp_max[15] ),
    .X(net451));
 sky130_fd_sc_hd__dlygate4sd3_1 hold452 (.A(\u_i2c.err_nack_r ),
    .X(net452));
 sky130_fd_sc_hd__dlygate4sd3_1 hold453 (.A(_0278_),
    .X(net453));
 sky130_fd_sc_hd__dlygate4sd3_1 hold454 (.A(\i2c_timeout[2] ),
    .X(net454));
 sky130_fd_sc_hd__dlygate4sd3_1 hold455 (.A(\r_temp_max[11] ),
    .X(net455));
 sky130_fd_sc_hd__dlygate4sd3_1 hold456 (.A(ema_primed),
    .X(net456));
 sky130_fd_sc_hd__dlygate4sd3_1 hold457 (.A(_0434_),
    .X(net457));
 sky130_fd_sc_hd__dlygate4sd3_1 hold458 (.A(\r_temp_max[14] ),
    .X(net458));
 sky130_fd_sc_hd__dlygate4sd3_1 hold459 (.A(\r_scratch[11] ),
    .X(net459));
 sky130_fd_sc_hd__dlygate4sd3_1 hold460 (.A(_0565_),
    .X(net460));
 sky130_fd_sc_hd__dlygate4sd3_1 hold461 (.A(\r_scratch[10] ),
    .X(net461));
 sky130_fd_sc_hd__dlygate4sd3_1 hold462 (.A(_0564_),
    .X(net462));
 sky130_fd_sc_hd__dlygate4sd3_1 hold463 (.A(\i2c_timeout[6] ),
    .X(net463));
 sky130_fd_sc_hd__dlygate4sd3_1 hold464 (.A(\r_temp_max[13] ),
    .X(net464));
 sky130_fd_sc_hd__dlygate4sd3_1 hold465 (.A(\i2c_temp_word[8] ),
    .X(net465));
 sky130_fd_sc_hd__dlygate4sd3_1 hold466 (.A(_0232_),
    .X(net466));
 sky130_fd_sc_hd__dlygate4sd3_1 hold467 (.A(\br_data[19] ),
    .X(net467));
 sky130_fd_sc_hd__dlygate4sd3_1 hold468 (.A(_0651_),
    .X(net468));
 sky130_fd_sc_hd__dlygate4sd3_1 hold469 (.A(\ms_div[4] ),
    .X(net469));
 sky130_fd_sc_hd__dlygate4sd3_1 hold470 (.A(\r_scratch[18] ),
    .X(net470));
 sky130_fd_sc_hd__dlygate4sd3_1 hold471 (.A(_0572_),
    .X(net471));
 sky130_fd_sc_hd__dlygate4sd3_1 hold472 (.A(\u_rx.state[1] ),
    .X(net472));
 sky130_fd_sc_hd__dlygate4sd3_1 hold473 (.A(\r_temp_filtered[11] ),
    .X(net473));
 sky130_fd_sc_hd__dlygate4sd3_1 hold474 (.A(\r_temp_raw[12] ),
    .X(net474));
 sky130_fd_sc_hd__dlygate4sd3_1 hold475 (.A(\r_temp_raw[11] ),
    .X(net475));
 sky130_fd_sc_hd__dlygate4sd3_1 hold476 (.A(\r_temp_raw[9] ),
    .X(net476));
 sky130_fd_sc_hd__dlygate4sd3_1 hold477 (.A(\u_i2c.rx_byte[4] ),
    .X(net477));
 sky130_fd_sc_hd__dlygate4sd3_1 hold478 (.A(alarm_latch_lo),
    .X(net478));
 sky130_fd_sc_hd__dlygate4sd3_1 hold479 (.A(\br_data[18] ),
    .X(net479));
 sky130_fd_sc_hd__dlygate4sd3_1 hold480 (.A(\br_data[13] ),
    .X(net480));
 sky130_fd_sc_hd__dlygate4sd3_1 hold481 (.A(\r_scratch[9] ),
    .X(net481));
 sky130_fd_sc_hd__dlygate4sd3_1 hold482 (.A(\u_i2c.t[0] ),
    .X(net482));
 sky130_fd_sc_hd__dlygate4sd3_1 hold483 (.A(\r_temp_max[2] ),
    .X(net483));
 sky130_fd_sc_hd__dlygate4sd3_1 hold484 (.A(\br_data[16] ),
    .X(net484));
 sky130_fd_sc_hd__dlygate4sd3_1 hold485 (.A(_0648_),
    .X(net485));
 sky130_fd_sc_hd__dlygate4sd3_1 hold486 (.A(\r_scratch[1] ),
    .X(net486));
 sky130_fd_sc_hd__dlygate4sd3_1 hold487 (.A(\r_scratch[29] ),
    .X(net487));
 sky130_fd_sc_hd__dlygate4sd3_1 hold488 (.A(_0583_),
    .X(net488));
 sky130_fd_sc_hd__dlygate4sd3_1 hold489 (.A(\r_scratch[0] ),
    .X(net489));
 sky130_fd_sc_hd__dlygate4sd3_1 hold490 (.A(\rx_data[2] ),
    .X(net490));
 sky130_fd_sc_hd__dlygate4sd3_1 hold491 (.A(\r_scratch[5] ),
    .X(net491));
 sky130_fd_sc_hd__dlygate4sd3_1 hold492 (.A(\br_data[8] ),
    .X(net492));
 sky130_fd_sc_hd__dlygate4sd3_1 hold493 (.A(_0640_),
    .X(net493));
 sky130_fd_sc_hd__dlygate4sd3_1 hold494 (.A(\br_data[17] ),
    .X(net494));
 sky130_fd_sc_hd__dlygate4sd3_1 hold495 (.A(_0649_),
    .X(net495));
 sky130_fd_sc_hd__dlygate4sd3_1 hold496 (.A(\wr_data[19] ),
    .X(net496));
 sky130_fd_sc_hd__dlygate4sd3_1 hold497 (.A(\u_i2c.rx_byte[6] ),
    .X(net497));
 sky130_fd_sc_hd__dlygate4sd3_1 hold498 (.A(\br_data[11] ),
    .X(net498));
 sky130_fd_sc_hd__dlygate4sd3_1 hold499 (.A(\r_scratch[16] ),
    .X(net499));
 sky130_fd_sc_hd__dlygate4sd3_1 hold500 (.A(_0570_),
    .X(net500));
 sky130_fd_sc_hd__dlygate4sd3_1 hold501 (.A(\r_temp_raw[15] ),
    .X(net501));
 sky130_fd_sc_hd__dlygate4sd3_1 hold502 (.A(\u_rx.data[5] ),
    .X(net502));
 sky130_fd_sc_hd__dlygate4sd3_1 hold503 (.A(\r_scratch[27] ),
    .X(net503));
 sky130_fd_sc_hd__dlygate4sd3_1 hold504 (.A(_0581_),
    .X(net504));
 sky130_fd_sc_hd__dlygate4sd3_1 hold505 (.A(\u_i2c.temp_hi[2] ),
    .X(net505));
 sky130_fd_sc_hd__dlygate4sd3_1 hold506 (.A(_0286_),
    .X(net506));
 sky130_fd_sc_hd__dlygate4sd3_1 hold507 (.A(\r_scratch[3] ),
    .X(net507));
 sky130_fd_sc_hd__dlygate4sd3_1 hold508 (.A(\br_addr[8] ),
    .X(net508));
 sky130_fd_sc_hd__dlygate4sd3_1 hold509 (.A(_0213_),
    .X(net509));
 sky130_fd_sc_hd__dlygate4sd3_1 hold510 (.A(\r_scratch[12] ),
    .X(net510));
 sky130_fd_sc_hd__dlygate4sd3_1 hold511 (.A(_0566_),
    .X(net511));
 sky130_fd_sc_hd__dlygate4sd3_1 hold512 (.A(\u_rx.data[7] ),
    .X(net512));
 sky130_fd_sc_hd__dlygate4sd3_1 hold513 (.A(\r_scratch[4] ),
    .X(net513));
 sky130_fd_sc_hd__dlygate4sd3_1 hold514 (.A(\u_rx.data[4] ),
    .X(net514));
 sky130_fd_sc_hd__dlygate4sd3_1 hold515 (.A(\wr_data[8] ),
    .X(net515));
 sky130_fd_sc_hd__dlygate4sd3_1 hold516 (.A(\r_scratch[6] ),
    .X(net516));
 sky130_fd_sc_hd__dlygate4sd3_1 hold517 (.A(\resp_val[1] ),
    .X(net517));
 sky130_fd_sc_hd__dlygate4sd3_1 hold518 (.A(\r_scratch[19] ),
    .X(net518));
 sky130_fd_sc_hd__dlygate4sd3_1 hold519 (.A(\u_i2c.rx_byte[2] ),
    .X(net519));
 sky130_fd_sc_hd__dlygate4sd3_1 hold520 (.A(\br_data[5] ),
    .X(net520));
 sky130_fd_sc_hd__dlygate4sd3_1 hold521 (.A(alarm_latch_hi),
    .X(net521));
 sky130_fd_sc_hd__dlygate4sd3_1 hold522 (.A(\u_rx.state[3] ),
    .X(net522));
 sky130_fd_sc_hd__dlygate4sd3_1 hold523 (.A(_0137_),
    .X(net523));
 sky130_fd_sc_hd__dlygate4sd3_1 hold524 (.A(\r_scratch[22] ),
    .X(net524));
 sky130_fd_sc_hd__dlygate4sd3_1 hold525 (.A(_0576_),
    .X(net525));
 sky130_fd_sc_hd__dlygate4sd3_1 hold526 (.A(\ms_div[13] ),
    .X(net526));
 sky130_fd_sc_hd__dlygate4sd3_1 hold527 (.A(\r_scratch[7] ),
    .X(net527));
 sky130_fd_sc_hd__dlygate4sd3_1 hold528 (.A(\u_ema.acc[0] ),
    .X(net528));
 sky130_fd_sc_hd__dlygate4sd3_1 hold529 (.A(\r_scratch[28] ),
    .X(net529));
 sky130_fd_sc_hd__dlygate4sd3_1 hold530 (.A(_0582_),
    .X(net530));
 sky130_fd_sc_hd__dlygate4sd3_1 hold531 (.A(\u_i2c.temp_lo[5] ),
    .X(net531));
 sky130_fd_sc_hd__dlygate4sd3_1 hold532 (.A(_0313_),
    .X(net532));
 sky130_fd_sc_hd__dlygate4sd3_1 hold533 (.A(\wr_data[16] ),
    .X(net533));
 sky130_fd_sc_hd__dlygate4sd3_1 hold534 (.A(\br_addr[7] ),
    .X(net534));
 sky130_fd_sc_hd__dlygate4sd3_1 hold535 (.A(_0212_),
    .X(net535));
 sky130_fd_sc_hd__dlygate4sd3_1 hold536 (.A(\r_scratch[25] ),
    .X(net536));
 sky130_fd_sc_hd__dlygate4sd3_1 hold537 (.A(_0579_),
    .X(net537));
 sky130_fd_sc_hd__dlygate4sd3_1 hold538 (.A(\rx_data[1] ),
    .X(net538));
 sky130_fd_sc_hd__dlygate4sd3_1 hold539 (.A(\r_scratch[8] ),
    .X(net539));
 sky130_fd_sc_hd__dlygate4sd3_1 hold540 (.A(\resp_val[17] ),
    .X(net540));
 sky130_fd_sc_hd__dlygate4sd3_1 hold541 (.A(\r_scratch[21] ),
    .X(net541));
 sky130_fd_sc_hd__dlygate4sd3_1 hold542 (.A(_0575_),
    .X(net542));
 sky130_fd_sc_hd__dlygate4sd3_1 hold543 (.A(\r_temp_min[0] ),
    .X(net543));
 sky130_fd_sc_hd__dlygate4sd3_1 hold544 (.A(\r_temp_raw[13] ),
    .X(net544));
 sky130_fd_sc_hd__dlygate4sd3_1 hold545 (.A(\br_addr[2] ),
    .X(net545));
 sky130_fd_sc_hd__dlygate4sd3_1 hold546 (.A(_0207_),
    .X(net546));
 sky130_fd_sc_hd__dlygate4sd3_1 hold547 (.A(\br_data[4] ),
    .X(net547));
 sky130_fd_sc_hd__dlygate4sd3_1 hold548 (.A(\r_scratch[20] ),
    .X(net548));
 sky130_fd_sc_hd__dlygate4sd3_1 hold549 (.A(_0574_),
    .X(net549));
 sky130_fd_sc_hd__dlygate4sd3_1 hold550 (.A(\wr_data[18] ),
    .X(net550));
 sky130_fd_sc_hd__dlygate4sd3_1 hold551 (.A(\r_scratch[15] ),
    .X(net551));
 sky130_fd_sc_hd__dlygate4sd3_1 hold552 (.A(_0569_),
    .X(net552));
 sky130_fd_sc_hd__dlygate4sd3_1 hold553 (.A(\r_temp_min[1] ),
    .X(net553));
 sky130_fd_sc_hd__dlygate4sd3_1 hold554 (.A(\r_temp_filtered[0] ),
    .X(net554));
 sky130_fd_sc_hd__dlygate4sd3_1 hold555 (.A(\br_addr[4] ),
    .X(net555));
 sky130_fd_sc_hd__dlygate4sd3_1 hold556 (.A(_0223_),
    .X(net556));
 sky130_fd_sc_hd__dlygate4sd3_1 hold557 (.A(\r_scratch[13] ),
    .X(net557));
 sky130_fd_sc_hd__dlygate4sd3_1 hold558 (.A(_0567_),
    .X(net558));
 sky130_fd_sc_hd__dlygate4sd3_1 hold559 (.A(\br_addr[3] ),
    .X(net559));
 sky130_fd_sc_hd__dlygate4sd3_1 hold560 (.A(_0208_),
    .X(net560));
 sky130_fd_sc_hd__dlygate4sd3_1 hold561 (.A(\resp_val[19] ),
    .X(net561));
 sky130_fd_sc_hd__dlygate4sd3_1 hold562 (.A(\u_rx.data[4] ),
    .X(net562));
 sky130_fd_sc_hd__dlygate4sd3_1 hold563 (.A(\u_rx.data[3] ),
    .X(net563));
 sky130_fd_sc_hd__dlygate4sd3_1 hold564 (.A(\br_data[22] ),
    .X(net564));
 sky130_fd_sc_hd__dlygate4sd3_1 hold565 (.A(_0678_),
    .X(net565));
 sky130_fd_sc_hd__dlygate4sd3_1 hold566 (.A(\r_scratch[26] ),
    .X(net566));
 sky130_fd_sc_hd__dlygate4sd3_1 hold567 (.A(_0580_),
    .X(net567));
 sky130_fd_sc_hd__dlygate4sd3_1 hold568 (.A(\br_data[3] ),
    .X(net568));
 sky130_fd_sc_hd__dlygate4sd3_1 hold569 (.A(\resp_val[18] ),
    .X(net569));
 sky130_fd_sc_hd__dlygate4sd3_1 hold570 (.A(\u_i2c.temp_hi[1] ),
    .X(net570));
 sky130_fd_sc_hd__dlygate4sd3_1 hold571 (.A(_0305_),
    .X(net571));
 sky130_fd_sc_hd__dlygate4sd3_1 hold572 (.A(\u_rx.cnt[15] ),
    .X(net572));
 sky130_fd_sc_hd__dlygate4sd3_1 hold573 (.A(\resp_val[15] ),
    .X(net573));
 sky130_fd_sc_hd__dlygate4sd3_1 hold574 (.A(\br_data[1] ),
    .X(net574));
 sky130_fd_sc_hd__dlygate4sd3_1 hold575 (.A(\resp_val[6] ),
    .X(net575));
 sky130_fd_sc_hd__dlygate4sd3_1 hold576 (.A(\br_addr[6] ),
    .X(net576));
 sky130_fd_sc_hd__dlygate4sd3_1 hold577 (.A(_0211_),
    .X(net577));
 sky130_fd_sc_hd__dlygate4sd3_1 hold578 (.A(\resp_val[13] ),
    .X(net578));
 sky130_fd_sc_hd__dlygate4sd3_1 hold579 (.A(\u_i2c.temp_hi[7] ),
    .X(net579));
 sky130_fd_sc_hd__dlygate4sd3_1 hold580 (.A(_0311_),
    .X(net580));
 sky130_fd_sc_hd__dlygate4sd3_1 hold581 (.A(\u_rx.shreg[7] ),
    .X(net581));
 sky130_fd_sc_hd__dlygate4sd3_1 hold582 (.A(\r_scratch[2] ),
    .X(net582));
 sky130_fd_sc_hd__dlygate4sd3_1 hold583 (.A(\u_rx.cnt[7] ),
    .X(net583));
 sky130_fd_sc_hd__dlygate4sd3_1 hold584 (.A(\resp_val[11] ),
    .X(net584));
 sky130_fd_sc_hd__dlygate4sd3_1 hold585 (.A(\resp_val[3] ),
    .X(net585));
 sky130_fd_sc_hd__dlygate4sd3_1 hold586 (.A(_0597_),
    .X(net586));
 sky130_fd_sc_hd__dlygate4sd3_1 hold587 (.A(\r_temp_filtered[13] ),
    .X(net587));
 sky130_fd_sc_hd__dlygate4sd3_1 hold588 (.A(\br_data[6] ),
    .X(net588));
 sky130_fd_sc_hd__dlygate4sd3_1 hold589 (.A(_0638_),
    .X(net589));
 sky130_fd_sc_hd__dlygate4sd3_1 hold590 (.A(\u_rx.shreg[1] ),
    .X(net590));
 sky130_fd_sc_hd__dlygate4sd3_1 hold591 (.A(\u_i2c.rx_byte[5] ),
    .X(net591));
 sky130_fd_sc_hd__dlygate4sd3_1 hold592 (.A(\u_rx.data[6] ),
    .X(net592));
 sky130_fd_sc_hd__dlygate4sd3_1 hold593 (.A(\u_rx.data[3] ),
    .X(net593));
 sky130_fd_sc_hd__dlygate4sd3_1 hold594 (.A(\r_temp_min[11] ),
    .X(net594));
 sky130_fd_sc_hd__dlygate4sd3_1 hold595 (.A(\resp_val[12] ),
    .X(net595));
 sky130_fd_sc_hd__dlygate4sd3_1 hold596 (.A(\wr_data[6] ),
    .X(net596));
 sky130_fd_sc_hd__dlygate4sd3_1 hold597 (.A(\rx_data[1] ),
    .X(net597));
 sky130_fd_sc_hd__dlygate4sd3_1 hold598 (.A(\resp_val[31] ),
    .X(net598));
 sky130_fd_sc_hd__dlygate4sd3_1 hold599 (.A(\resp_val[14] ),
    .X(net599));
 sky130_fd_sc_hd__dlygate4sd3_1 hold600 (.A(\br_state[1] ),
    .X(net600));
 sky130_fd_sc_hd__dlygate4sd3_1 hold601 (.A(\br_data[2] ),
    .X(net601));
 sky130_fd_sc_hd__dlygate4sd3_1 hold602 (.A(\i2c_temp_word[7] ),
    .X(net602));
 sky130_fd_sc_hd__dlygate4sd3_1 hold603 (.A(\u_i2c.temp_hi[0] ),
    .X(net603));
 sky130_fd_sc_hd__dlygate4sd3_1 hold604 (.A(\u_rx.cnt[4] ),
    .X(net604));
 sky130_fd_sc_hd__dlygate4sd3_1 hold605 (.A(\br_data[12] ),
    .X(net605));
 sky130_fd_sc_hd__dlygate4sd3_1 hold606 (.A(\resp_val[22] ),
    .X(net606));
 sky130_fd_sc_hd__dlygate4sd3_1 hold607 (.A(\resp_val[20] ),
    .X(net607));
 sky130_fd_sc_hd__dlygate4sd3_1 hold608 (.A(\r_scratch[23] ),
    .X(net608));
 sky130_fd_sc_hd__dlygate4sd3_1 hold609 (.A(_0577_),
    .X(net609));
 sky130_fd_sc_hd__dlygate4sd3_1 hold610 (.A(\br_data[15] ),
    .X(net610));
 sky130_fd_sc_hd__dlygate4sd3_1 hold611 (.A(\rx_data[0] ),
    .X(net611));
 sky130_fd_sc_hd__dlygate4sd3_1 hold612 (.A(\wr_data[17] ),
    .X(net612));
 sky130_fd_sc_hd__dlygate4sd3_1 hold613 (.A(_0673_),
    .X(net613));
 sky130_fd_sc_hd__dlygate4sd3_1 hold614 (.A(\resp_val[29] ),
    .X(net614));
 sky130_fd_sc_hd__dlygate4sd3_1 hold615 (.A(\br_data[14] ),
    .X(net615));
 sky130_fd_sc_hd__dlygate4sd3_1 hold616 (.A(\u_rx.cnt[14] ),
    .X(net616));
 sky130_fd_sc_hd__dlygate4sd3_1 hold617 (.A(\r_temp_filtered[15] ),
    .X(net617));
 sky130_fd_sc_hd__dlygate4sd3_1 hold618 (.A(\r_scratch[14] ),
    .X(net618));
 sky130_fd_sc_hd__dlygate4sd3_1 hold619 (.A(_0568_),
    .X(net619));
 sky130_fd_sc_hd__dlygate4sd3_1 hold620 (.A(\resp_val[26] ),
    .X(net620));
 sky130_fd_sc_hd__dlygate4sd3_1 hold621 (.A(\r_temp_raw[8] ),
    .X(net621));
 sky130_fd_sc_hd__dlygate4sd3_1 hold622 (.A(\resp_val[2] ),
    .X(net622));
 sky130_fd_sc_hd__dlygate4sd3_1 hold623 (.A(\i2c_temp_word[5] ),
    .X(net623));
 sky130_fd_sc_hd__dlygate4sd3_1 hold624 (.A(\u_i2c.rx_byte[3] ),
    .X(net624));
 sky130_fd_sc_hd__dlygate4sd3_1 hold625 (.A(\resp_val[7] ),
    .X(net625));
 sky130_fd_sc_hd__dlygate4sd3_1 hold626 (.A(\resp_val[4] ),
    .X(net626));
 sky130_fd_sc_hd__dlygate4sd3_1 hold627 (.A(\resp_val[5] ),
    .X(net627));
 sky130_fd_sc_hd__dlygate4sd3_1 hold628 (.A(\u_rx.bitidx[3] ),
    .X(net628));
 sky130_fd_sc_hd__dlygate4sd3_1 hold629 (.A(\resp_val[9] ),
    .X(net629));
 sky130_fd_sc_hd__dlygate4sd3_1 hold630 (.A(\resp_val[0] ),
    .X(net630));
 sky130_fd_sc_hd__dlygate4sd3_1 hold631 (.A(\u_i2c.temp_lo[7] ),
    .X(net631));
 sky130_fd_sc_hd__dlygate4sd3_1 hold632 (.A(_0315_),
    .X(net632));
 sky130_fd_sc_hd__dlygate4sd3_1 hold633 (.A(\wr_addr[4] ),
    .X(net633));
 sky130_fd_sc_hd__dlygate4sd3_1 hold634 (.A(\i2c_timeout[7] ),
    .X(net634));
 sky130_fd_sc_hd__dlygate4sd3_1 hold635 (.A(_0457_),
    .X(net635));
 sky130_fd_sc_hd__dlygate4sd3_1 hold636 (.A(\u_rx.shreg[2] ),
    .X(net636));
 sky130_fd_sc_hd__dlygate4sd3_1 hold637 (.A(\r_scratch[17] ),
    .X(net637));
 sky130_fd_sc_hd__dlygate4sd3_1 hold638 (.A(_0571_),
    .X(net638));
 sky130_fd_sc_hd__dlygate4sd3_1 hold639 (.A(\r_temp_min[8] ),
    .X(net639));
 sky130_fd_sc_hd__dlygate4sd3_1 hold640 (.A(\resp_val[21] ),
    .X(net640));
 sky130_fd_sc_hd__dlygate4sd3_1 hold641 (.A(\resp_val[25] ),
    .X(net641));
 sky130_fd_sc_hd__dlygate4sd3_1 hold642 (.A(\resp_val[16] ),
    .X(net642));
 sky130_fd_sc_hd__dlygate4sd3_1 hold643 (.A(\resp_val[30] ),
    .X(net643));
 sky130_fd_sc_hd__dlygate4sd3_1 hold644 (.A(\resp_val[8] ),
    .X(net644));
 sky130_fd_sc_hd__dlygate4sd3_1 hold645 (.A(\resp_val[27] ),
    .X(net645));
 sky130_fd_sc_hd__dlygate4sd3_1 hold646 (.A(_0621_),
    .X(net646));
 sky130_fd_sc_hd__dlygate4sd3_1 hold647 (.A(\resp_val[10] ),
    .X(net647));
 sky130_fd_sc_hd__dlygate4sd3_1 hold648 (.A(\rx_data[2] ),
    .X(net648));
 sky130_fd_sc_hd__dlygate4sd3_1 hold649 (.A(\u_rx.data[7] ),
    .X(net649));
 sky130_fd_sc_hd__dlygate4sd3_1 hold650 (.A(\ms_cnt[11] ),
    .X(net650));
 sky130_fd_sc_hd__dlygate4sd3_1 hold651 (.A(\resp_val[23] ),
    .X(net651));
 sky130_fd_sc_hd__dlygate4sd3_1 hold652 (.A(\u_i2c.t[4] ),
    .X(net652));
 sky130_fd_sc_hd__dlygate4sd3_1 hold653 (.A(\ms_cnt[27] ),
    .X(net653));
 sky130_fd_sc_hd__dlygate4sd3_1 hold654 (.A(\resp_val[24] ),
    .X(net654));
 sky130_fd_sc_hd__dlygate4sd3_1 hold655 (.A(f_sample_valid),
    .X(net655));
 sky130_fd_sc_hd__dlygate4sd3_1 hold656 (.A(tx_busy),
    .X(net656));
 sky130_fd_sc_hd__dlygate4sd3_1 hold657 (.A(_0122_),
    .X(net657));
 sky130_fd_sc_hd__dlygate4sd3_1 hold658 (.A(\ms_div[15] ),
    .X(net658));
 sky130_fd_sc_hd__dlygate4sd3_1 hold659 (.A(\resp_val[28] ),
    .X(net659));
 sky130_fd_sc_hd__dlygate4sd3_1 hold660 (.A(\r_temp_filtered[10] ),
    .X(net660));
 sky130_fd_sc_hd__dlygate4sd3_1 hold661 (.A(\r_temp_raw[14] ),
    .X(net661));
 sky130_fd_sc_hd__dlygate4sd3_1 hold662 (.A(\u_rx.data[6] ),
    .X(net662));
 sky130_fd_sc_hd__dlygate4sd3_1 hold663 (.A(\r_temp_min[4] ),
    .X(net663));
 sky130_fd_sc_hd__dlygate4sd3_1 hold664 (.A(\u_i2c.err_timeout_r ),
    .X(net664));
 sky130_fd_sc_hd__dlygate4sd3_1 hold665 (.A(\r_temp_raw[7] ),
    .X(net665));
 sky130_fd_sc_hd__dlygate4sd3_1 hold666 (.A(\r_temp_min[2] ),
    .X(net666));
 sky130_fd_sc_hd__dlygate4sd3_1 hold667 (.A(i2c_err_timeout),
    .X(net667));
 sky130_fd_sc_hd__dlygate4sd3_1 hold668 (.A(\r_temp_max[6] ),
    .X(net668));
 sky130_fd_sc_hd__dlygate4sd3_1 hold669 (.A(\u_i2c.wd[14] ),
    .X(net669));
 sky130_fd_sc_hd__dlygate4sd3_1 hold670 (.A(\u_i2c.wd[2] ),
    .X(net670));
 sky130_fd_sc_hd__dlygate4sd3_1 hold671 (.A(\r_temp_filtered[7] ),
    .X(net671));
 sky130_fd_sc_hd__dlygate4sd3_1 hold672 (.A(\r_temp_max[7] ),
    .X(net672));
 sky130_fd_sc_hd__dlygate4sd3_1 hold673 (.A(\u_i2c.wd[5] ),
    .X(net673));
 sky130_fd_sc_hd__dlygate4sd3_1 hold674 (.A(\u_rx.cnt[5] ),
    .X(net674));
 sky130_fd_sc_hd__dlygate4sd3_1 hold675 (.A(\i2c_temp_word[6] ),
    .X(net675));
 sky130_fd_sc_hd__dlygate4sd3_1 hold676 (.A(_0153_),
    .X(net676));
 sky130_fd_sc_hd__dlygate4sd3_1 hold677 (.A(\u_i2c.shreg[7] ),
    .X(net677));
 sky130_fd_sc_hd__dlygate4sd3_1 hold678 (.A(\r_scratch[31] ),
    .X(net678));
 sky130_fd_sc_hd__dlygate4sd3_1 hold679 (.A(\ms_cnt[19] ),
    .X(net679));
 sky130_fd_sc_hd__dlygate4sd3_1 hold680 (.A(\u_tx.cnt[14] ),
    .X(net680));
 sky130_fd_sc_hd__dlygate4sd3_1 hold681 (.A(\r_temp_filtered[9] ),
    .X(net681));
 sky130_fd_sc_hd__dlygate4sd3_1 hold682 (.A(\r_scratch[24] ),
    .X(net682));
 sky130_fd_sc_hd__dlygate4sd3_1 hold683 (.A(_0578_),
    .X(net683));
 sky130_fd_sc_hd__dlygate4sd3_1 hold684 (.A(\r_temp_raw[5] ),
    .X(net684));
 sky130_fd_sc_hd__dlygate4sd3_1 hold685 (.A(\u_rx.cnt[8] ),
    .X(net685));
 sky130_fd_sc_hd__dlygate4sd3_1 hold686 (.A(\u_alarm.cnt_hi[3] ),
    .X(net686));
 sky130_fd_sc_hd__dlygate4sd3_1 hold687 (.A(\ms_cnt[7] ),
    .X(net687));
 sky130_fd_sc_hd__dlygate4sd3_1 hold688 (.A(\ms_div[1] ),
    .X(net688));
 sky130_fd_sc_hd__dlygate4sd3_1 hold689 (.A(_0044_),
    .X(net689));
 sky130_fd_sc_hd__dlygate4sd3_1 hold690 (.A(\ms_cnt[29] ),
    .X(net690));
 sky130_fd_sc_hd__dlygate4sd3_1 hold691 (.A(\u_tx.cnt[13] ),
    .X(net691));
 sky130_fd_sc_hd__dlygate4sd3_1 hold692 (.A(\u_alarm.cnt_lo[6] ),
    .X(net692));
 sky130_fd_sc_hd__dlygate4sd3_1 hold693 (.A(\wr_data[24] ),
    .X(net693));
 sky130_fd_sc_hd__dlygate4sd3_1 hold694 (.A(\r_i2c_cfg[25] ),
    .X(net694));
 sky130_fd_sc_hd__dlygate4sd3_1 hold695 (.A(_0184_),
    .X(net695));
 sky130_fd_sc_hd__dlygate4sd3_1 hold696 (.A(\r_temp_filtered[6] ),
    .X(net696));
 sky130_fd_sc_hd__dlygate4sd3_1 hold697 (.A(\u_tx.cnt[12] ),
    .X(net697));
 sky130_fd_sc_hd__dlygate4sd3_1 hold698 (.A(\u_alarm.cnt_lo[3] ),
    .X(net698));
 sky130_fd_sc_hd__dlygate4sd3_1 hold699 (.A(\wr_data[27] ),
    .X(net699));
 sky130_fd_sc_hd__dlygate4sd3_1 hold700 (.A(\u_alarm.cnt_hi[5] ),
    .X(net700));
 sky130_fd_sc_hd__dlygate4sd3_1 hold701 (.A(\ms_cnt[3] ),
    .X(net701));
 sky130_fd_sc_hd__dlygate4sd3_1 hold702 (.A(\u_alarm.cnt_hi[2] ),
    .X(net702));
 sky130_fd_sc_hd__dlygate4sd3_1 hold703 (.A(\r_scratch[30] ),
    .X(net703));
 sky130_fd_sc_hd__dlygate4sd3_1 hold704 (.A(_0584_),
    .X(net704));
 sky130_fd_sc_hd__dlygate4sd3_1 hold705 (.A(\r_temp_max[3] ),
    .X(net705));
 sky130_fd_sc_hd__dlygate4sd3_1 hold706 (.A(\r_temp_max[9] ),
    .X(net706));
 sky130_fd_sc_hd__dlygate4sd3_1 hold707 (.A(\u_alarm.cnt_hi[6] ),
    .X(net707));
 sky130_fd_sc_hd__dlygate4sd3_1 hold708 (.A(\u_rx.bitidx[2] ),
    .X(net708));
 sky130_fd_sc_hd__dlygate4sd3_1 hold709 (.A(\u_tx.shreg[1] ),
    .X(net709));
 sky130_fd_sc_hd__dlygate4sd3_1 hold710 (.A(_0142_),
    .X(net710));
 sky130_fd_sc_hd__dlygate4sd3_1 hold711 (.A(\rd_addr[2] ),
    .X(net711));
 sky130_fd_sc_hd__dlygate4sd3_1 hold712 (.A(\u_rx.cnt[6] ),
    .X(net712));
 sky130_fd_sc_hd__dlygate4sd3_1 hold713 (.A(\u_i2c.rx_bit ),
    .X(net713));
 sky130_fd_sc_hd__dlygate4sd3_1 hold714 (.A(\r_temp_min[3] ),
    .X(net714));
 sky130_fd_sc_hd__dlygate4sd3_1 hold715 (.A(\r_i2c_cfg[24] ),
    .X(net715));
 sky130_fd_sc_hd__dlygate4sd3_1 hold716 (.A(_0183_),
    .X(net716));
 sky130_fd_sc_hd__dlygate4sd3_1 hold717 (.A(\u_i2c.byte_step[0] ),
    .X(net717));
 sky130_fd_sc_hd__dlygate4sd3_1 hold718 (.A(\i2c_temp_word[4] ),
    .X(net718));
 sky130_fd_sc_hd__dlygate4sd3_1 hold719 (.A(_0228_),
    .X(net719));
 sky130_fd_sc_hd__dlygate4sd3_1 hold720 (.A(\r_sample_cnt[7] ),
    .X(net720));
 sky130_fd_sc_hd__dlygate4sd3_1 hold721 (.A(\r_error_cnt[26] ),
    .X(net721));
 sky130_fd_sc_hd__dlygate4sd3_1 hold722 (.A(\r_i2c_cfg[18] ),
    .X(net722));
 sky130_fd_sc_hd__dlygate4sd3_1 hold723 (.A(\u_rx.cnt[9] ),
    .X(net723));
 sky130_fd_sc_hd__dlygate4sd3_1 hold724 (.A(\r_sample_period[18] ),
    .X(net724));
 sky130_fd_sc_hd__dlygate4sd3_1 hold725 (.A(\u_rx.cnt[3] ),
    .X(net725));
 sky130_fd_sc_hd__dlygate4sd3_1 hold726 (.A(\ema_y[6] ),
    .X(net726));
 sky130_fd_sc_hd__dlygate4sd3_1 hold727 (.A(\u_tx.cnt[3] ),
    .X(net727));
 sky130_fd_sc_hd__dlygate4sd3_1 hold728 (.A(\i2c_temp_word[10] ),
    .X(net728));
 sky130_fd_sc_hd__dlygate4sd3_1 hold729 (.A(\u_tx.shreg[0] ),
    .X(net729));
 sky130_fd_sc_hd__dlygate4sd3_1 hold730 (.A(\r_error_cnt[20] ),
    .X(net730));
 sky130_fd_sc_hd__dlygate4sd3_1 hold731 (.A(\u_tx.cnt[2] ),
    .X(net731));
 sky130_fd_sc_hd__dlygate4sd3_1 hold732 (.A(\ms_cnt[13] ),
    .X(net732));
 sky130_fd_sc_hd__dlygate4sd3_1 hold733 (.A(\u_tx.cnt[11] ),
    .X(net733));
 sky130_fd_sc_hd__dlygate4sd3_1 hold734 (.A(\ms_cnt[16] ),
    .X(net734));
 sky130_fd_sc_hd__dlygate4sd3_1 hold735 (.A(\u_alarm.cnt_lo[5] ),
    .X(net735));
 sky130_fd_sc_hd__dlygate4sd3_1 hold736 (.A(\max_q[1] ),
    .X(net736));
 sky130_fd_sc_hd__dlygate4sd3_1 hold737 (.A(\ms_cnt[15] ),
    .X(net737));
 sky130_fd_sc_hd__dlygate4sd3_1 hold738 (.A(\u_rx.cnt[11] ),
    .X(net738));
 sky130_fd_sc_hd__dlygate4sd3_1 hold739 (.A(\ms_cnt[31] ),
    .X(net739));
 sky130_fd_sc_hd__dlygate4sd3_1 hold740 (.A(\ms_cnt[21] ),
    .X(net740));
 sky130_fd_sc_hd__dlygate4sd3_1 hold741 (.A(\u_i2c.t[15] ),
    .X(net741));
 sky130_fd_sc_hd__dlygate4sd3_1 hold742 (.A(\u_ema.acc[2] ),
    .X(net742));
 sky130_fd_sc_hd__dlygate4sd3_1 hold743 (.A(\u_i2c.wd[15] ),
    .X(net743));
 sky130_fd_sc_hd__dlygate4sd3_1 hold744 (.A(\r_temp_max[0] ),
    .X(net744));
 sky130_fd_sc_hd__dlygate4sd3_1 hold745 (.A(\u_i2c.attempt[0] ),
    .X(net745));
 sky130_fd_sc_hd__dlygate4sd3_1 hold746 (.A(\u_i2c.rx_byte[1] ),
    .X(net746));
 sky130_fd_sc_hd__dlygate4sd3_1 hold747 (.A(\u_rx.cnt[13] ),
    .X(net747));
 sky130_fd_sc_hd__dlygate4sd3_1 hold748 (.A(\r_error_cnt[18] ),
    .X(net748));
 sky130_fd_sc_hd__dlygate4sd3_1 hold749 (.A(\r_temp_min[6] ),
    .X(net749));
 sky130_fd_sc_hd__dlygate4sd3_1 hold750 (.A(\r_i2c_cfg[28] ),
    .X(net750));
 sky130_fd_sc_hd__dlygate4sd3_1 hold751 (.A(_0187_),
    .X(net751));
 sky130_fd_sc_hd__dlygate4sd3_1 hold752 (.A(\u_rx.state[2] ),
    .X(net752));
 sky130_fd_sc_hd__dlygate4sd3_1 hold753 (.A(\u_alarm.cnt_hi[7] ),
    .X(net753));
 sky130_fd_sc_hd__dlygate4sd3_1 hold754 (.A(\ms_cnt[23] ),
    .X(net754));
 sky130_fd_sc_hd__dlygate4sd3_1 hold755 (.A(\u_tx.cnt[9] ),
    .X(net755));
 sky130_fd_sc_hd__dlygate4sd3_1 hold756 (.A(\u_tx.cnt[6] ),
    .X(net756));
 sky130_fd_sc_hd__dlygate4sd3_1 hold757 (.A(\r_temp_min[7] ),
    .X(net757));
 sky130_fd_sc_hd__dlygate4sd3_1 hold758 (.A(\r_i2c_cfg[1] ),
    .X(net758));
 sky130_fd_sc_hd__dlygate4sd3_1 hold759 (.A(\u_tx.bitidx[3] ),
    .X(net759));
 sky130_fd_sc_hd__dlygate4sd3_1 hold760 (.A(\r_temp_min[10] ),
    .X(net760));
 sky130_fd_sc_hd__dlygate4sd3_1 hold761 (.A(\r_temp_raw[4] ),
    .X(net761));
 sky130_fd_sc_hd__dlygate4sd3_1 hold762 (.A(\r_i2c_cfg[23] ),
    .X(net762));
 sky130_fd_sc_hd__dlygate4sd3_1 hold763 (.A(_0182_),
    .X(net763));
 sky130_fd_sc_hd__dlygate4sd3_1 hold764 (.A(\ms_div[12] ),
    .X(net764));
 sky130_fd_sc_hd__dlygate4sd3_1 hold765 (.A(\max_q[5] ),
    .X(net765));
 sky130_fd_sc_hd__dlygate4sd3_1 hold766 (.A(\r_i2c_cfg[2] ),
    .X(net766));
 sky130_fd_sc_hd__dlygate4sd3_1 hold767 (.A(\r_i2c_cfg[0] ),
    .X(net767));
 sky130_fd_sc_hd__dlygate4sd3_1 hold768 (.A(\ms_div[10] ),
    .X(net768));
 sky130_fd_sc_hd__dlygate4sd3_1 hold769 (.A(\r_temp_raw[10] ),
    .X(net769));
 sky130_fd_sc_hd__dlygate4sd3_1 hold770 (.A(\wr_data[21] ),
    .X(net770));
 sky130_fd_sc_hd__dlygate4sd3_1 hold771 (.A(_0180_),
    .X(net771));
 sky130_fd_sc_hd__dlygate4sd3_1 hold772 (.A(\u_tx.cnt[15] ),
    .X(net772));
 sky130_fd_sc_hd__dlygate4sd3_1 hold773 (.A(\u_i2c.t[12] ),
    .X(net773));
 sky130_fd_sc_hd__dlygate4sd3_1 hold774 (.A(\u_i2c.byte_step[3] ),
    .X(net774));
 sky130_fd_sc_hd__dlygate4sd3_1 hold775 (.A(_0131_),
    .X(net775));
 sky130_fd_sc_hd__dlygate4sd3_1 hold776 (.A(\ms_div[7] ),
    .X(net776));
 sky130_fd_sc_hd__dlygate4sd3_1 hold777 (.A(\r_sample_period[21] ),
    .X(net777));
 sky130_fd_sc_hd__dlygate4sd3_1 hold778 (.A(\wr_data[20] ),
    .X(net778));
 sky130_fd_sc_hd__dlygate4sd3_1 hold779 (.A(_0510_),
    .X(net779));
 sky130_fd_sc_hd__dlygate4sd3_1 hold780 (.A(\ema_x[9] ),
    .X(net780));
 sky130_fd_sc_hd__dlygate4sd3_1 hold781 (.A(\ema_x[13] ),
    .X(net781));
 sky130_fd_sc_hd__dlygate4sd3_1 hold782 (.A(\ms_cnt[5] ),
    .X(net782));
 sky130_fd_sc_hd__dlygate4sd3_1 hold783 (.A(\ms_cnt[9] ),
    .X(net783));
 sky130_fd_sc_hd__dlygate4sd3_1 hold784 (.A(\ms_cnt[30] ),
    .X(net784));
 sky130_fd_sc_hd__dlygate4sd3_1 hold785 (.A(\r_temp_min[14] ),
    .X(net785));
 sky130_fd_sc_hd__dlygate4sd3_1 hold786 (.A(\max_q[11] ),
    .X(net786));
 sky130_fd_sc_hd__dlygate4sd3_1 hold787 (.A(\ema_x[12] ),
    .X(net787));
 sky130_fd_sc_hd__dlygate4sd3_1 hold788 (.A(\r_i2c_cfg[4] ),
    .X(net788));
 sky130_fd_sc_hd__dlygate4sd3_1 hold789 (.A(\r_temp_min[13] ),
    .X(net789));
 sky130_fd_sc_hd__dlygate4sd3_1 hold790 (.A(\ms_cnt[25] ),
    .X(net790));
 sky130_fd_sc_hd__dlygate4sd3_1 hold791 (.A(\u_i2c.wd[13] ),
    .X(net791));
 sky130_fd_sc_hd__dlygate4sd3_1 hold792 (.A(_0708_),
    .X(net792));
 sky130_fd_sc_hd__dlygate4sd3_1 hold793 (.A(\ms_div[8] ),
    .X(net793));
 sky130_fd_sc_hd__dlygate4sd3_1 hold794 (.A(\r_temp_min[9] ),
    .X(net794));
 sky130_fd_sc_hd__dlygate4sd3_1 hold795 (.A(\r_i2c_cfg[20] ),
    .X(net795));
 sky130_fd_sc_hd__dlygate4sd3_1 hold796 (.A(\r_temp_min[5] ),
    .X(net796));
 sky130_fd_sc_hd__dlygate4sd3_1 hold797 (.A(\u_i2c.wd[7] ),
    .X(net797));
 sky130_fd_sc_hd__dlygate4sd3_1 hold798 (.A(\r_alarm_low_warn[15] ),
    .X(net798));
 sky130_fd_sc_hd__dlygate4sd3_1 hold799 (.A(\u_rx.cnt[2] ),
    .X(net799));
 sky130_fd_sc_hd__dlygate4sd3_1 hold800 (.A(\r_ctrl[3] ),
    .X(net800));
 sky130_fd_sc_hd__dlygate4sd3_1 hold801 (.A(\wr_data[26] ),
    .X(net801));
 sky130_fd_sc_hd__dlygate4sd3_1 hold802 (.A(_0185_),
    .X(net802));
 sky130_fd_sc_hd__dlygate4sd3_1 hold803 (.A(\u_tx.cnt[8] ),
    .X(net803));
 sky130_fd_sc_hd__dlygate4sd3_1 hold804 (.A(\u_tx.cnt[5] ),
    .X(net804));
 sky130_fd_sc_hd__dlygate4sd3_1 hold805 (.A(\r_i2c_cfg[22] ),
    .X(net805));
 sky130_fd_sc_hd__dlygate4sd3_1 hold806 (.A(_0181_),
    .X(net806));
 sky130_fd_sc_hd__dlygate4sd3_1 hold807 (.A(\u_alarm.cnt_lo[7] ),
    .X(net807));
 sky130_fd_sc_hd__dlygate4sd3_1 hold808 (.A(\r_i2c_cfg[19] ),
    .X(net808));
 sky130_fd_sc_hd__dlygate4sd3_1 hold809 (.A(\u_i2c.bit_idx[1] ),
    .X(net809));
 sky130_fd_sc_hd__dlygate4sd3_1 hold810 (.A(\ms_div[6] ),
    .X(net810));
 sky130_fd_sc_hd__dlygate4sd3_1 hold811 (.A(\r_i2c_cfg[5] ),
    .X(net811));
 sky130_fd_sc_hd__dlygate4sd3_1 hold812 (.A(\max_q[6] ),
    .X(net812));
 sky130_fd_sc_hd__dlygate4sd3_1 hold813 (.A(\max_q[10] ),
    .X(net813));
 sky130_fd_sc_hd__dlygate4sd3_1 hold814 (.A(\u_i2c.wd[10] ),
    .X(net814));
 sky130_fd_sc_hd__dlygate4sd3_1 hold815 (.A(\max_q[4] ),
    .X(net815));
 sky130_fd_sc_hd__dlygate4sd3_1 hold816 (.A(\wr_data[13] ),
    .X(net816));
 sky130_fd_sc_hd__dlygate4sd3_1 hold817 (.A(\r_temp_min[12] ),
    .X(net817));
 sky130_fd_sc_hd__dlygate4sd3_1 hold818 (.A(\wr_data[10] ),
    .X(net818));
 sky130_fd_sc_hd__dlygate4sd3_1 hold819 (.A(\resp_idx[2] ),
    .X(net819));
 sky130_fd_sc_hd__dlygate4sd3_1 hold820 (.A(\r_alarm_high_warn[2] ),
    .X(net820));
 sky130_fd_sc_hd__dlygate4sd3_1 hold821 (.A(\wr_data[22] ),
    .X(net821));
 sky130_fd_sc_hd__dlygate4sd3_1 hold822 (.A(_0512_),
    .X(net822));
 sky130_fd_sc_hd__dlygate4sd3_1 hold823 (.A(\u_rx.cnt[10] ),
    .X(net823));
 sky130_fd_sc_hd__dlygate4sd3_1 hold824 (.A(\r_alarm_high_warn[0] ),
    .X(net824));
 sky130_fd_sc_hd__dlygate4sd3_1 hold825 (.A(\ms_cnt[17] ),
    .X(net825));
 sky130_fd_sc_hd__dlygate4sd3_1 hold826 (.A(\rd_addr[8] ),
    .X(net826));
 sky130_fd_sc_hd__dlygate4sd3_1 hold827 (.A(\u_i2c.t[6] ),
    .X(net827));
 sky130_fd_sc_hd__dlygate4sd3_1 hold828 (.A(\r_sample_cnt[9] ),
    .X(net828));
 sky130_fd_sc_hd__dlygate4sd3_1 hold829 (.A(\wr_data[12] ),
    .X(net829));
 sky130_fd_sc_hd__dlygate4sd3_1 hold830 (.A(\u_i2c.rx_byte[7] ),
    .X(net830));
 sky130_fd_sc_hd__dlygate4sd3_1 hold831 (.A(\u_rx.bitidx[1] ),
    .X(net831));
 sky130_fd_sc_hd__dlygate4sd3_1 hold832 (.A(\r_error_cnt[22] ),
    .X(net832));
 sky130_fd_sc_hd__dlygate4sd3_1 hold833 (.A(\r_i2c_cfg[30] ),
    .X(net833));
 sky130_fd_sc_hd__dlygate4sd3_1 hold834 (.A(_0189_),
    .X(net834));
 sky130_fd_sc_hd__dlygate4sd3_1 hold835 (.A(\max_q[8] ),
    .X(net835));
 sky130_fd_sc_hd__dlygate4sd3_1 hold836 (.A(\ema_x[11] ),
    .X(net836));
 sky130_fd_sc_hd__dlygate4sd3_1 hold837 (.A(\u_i2c.attempt[6] ),
    .X(net837));
 sky130_fd_sc_hd__dlygate4sd3_1 hold838 (.A(\r_i2c_cfg[29] ),
    .X(net838));
 sky130_fd_sc_hd__dlygate4sd3_1 hold839 (.A(_0188_),
    .X(net839));
 sky130_fd_sc_hd__dlygate4sd3_1 hold840 (.A(\r_i2c_cfg[31] ),
    .X(net840));
 sky130_fd_sc_hd__dlygate4sd3_1 hold841 (.A(\u_i2c.t[8] ),
    .X(net841));
 sky130_fd_sc_hd__dlygate4sd3_1 hold842 (.A(\u_i2c.wd[8] ),
    .X(net842));
 sky130_fd_sc_hd__dlygate4sd3_1 hold843 (.A(\wr_data[11] ),
    .X(net843));
 sky130_fd_sc_hd__dlygate4sd3_1 hold844 (.A(_0501_),
    .X(net844));
 sky130_fd_sc_hd__dlygate4sd3_1 hold845 (.A(\max_q[12] ),
    .X(net845));
 sky130_fd_sc_hd__dlygate4sd3_1 hold846 (.A(\u_i2c.wd[11] ),
    .X(net846));
 sky130_fd_sc_hd__dlygate4sd3_1 hold847 (.A(\r_alarm_low_warn[0] ),
    .X(net847));
 sky130_fd_sc_hd__dlygate4sd3_1 hold848 (.A(\u_alarm.cnt_lo[1] ),
    .X(net848));
 sky130_fd_sc_hd__dlygate4sd3_1 hold849 (.A(\max_q[15] ),
    .X(net849));
 sky130_fd_sc_hd__dlygate4sd3_1 hold850 (.A(_0011_),
    .X(net850));
 sky130_fd_sc_hd__dlygate4sd3_1 hold851 (.A(\max_q[13] ),
    .X(net851));
 sky130_fd_sc_hd__dlygate4sd3_1 hold852 (.A(\r_alarm_low_warn[7] ),
    .X(net852));
 sky130_fd_sc_hd__dlygate4sd3_1 hold853 (.A(\ms_cnt[1] ),
    .X(net853));
 sky130_fd_sc_hd__dlygate4sd3_1 hold854 (.A(\max_q[14] ),
    .X(net854));
 sky130_fd_sc_hd__dlygate4sd3_1 hold855 (.A(\wr_data[29] ),
    .X(net855));
 sky130_fd_sc_hd__dlygate4sd3_1 hold856 (.A(\ms_div[11] ),
    .X(net856));
 sky130_fd_sc_hd__dlygate4sd3_1 hold857 (.A(\u_i2c.t[9] ),
    .X(net857));
 sky130_fd_sc_hd__dlygate4sd3_1 hold858 (.A(\r_alarm_high_warn[6] ),
    .X(net858));
 sky130_fd_sc_hd__dlygate4sd3_1 hold859 (.A(\max_q[3] ),
    .X(net859));
 sky130_fd_sc_hd__dlygate4sd3_1 hold860 (.A(\r_alarm_high_warn[3] ),
    .X(net860));
 sky130_fd_sc_hd__dlygate4sd3_1 hold861 (.A(\r_sample_period[26] ),
    .X(net861));
 sky130_fd_sc_hd__dlygate4sd3_1 hold862 (.A(\rd_addr[5] ),
    .X(net862));
 sky130_fd_sc_hd__dlygate4sd3_1 hold863 (.A(\u_tx.bitidx[2] ),
    .X(net863));
 sky130_fd_sc_hd__dlygate4sd3_1 hold864 (.A(\max_q[9] ),
    .X(net864));
 sky130_fd_sc_hd__dlygate4sd3_1 hold865 (.A(\wr_data[27] ),
    .X(net865));
 sky130_fd_sc_hd__dlygate4sd3_1 hold866 (.A(\u_rx.rx_prev ),
    .X(net866));
 sky130_fd_sc_hd__dlygate4sd3_1 hold867 (.A(\wr_data[14] ),
    .X(net867));
 sky130_fd_sc_hd__dlygate4sd3_1 hold868 (.A(\u_alarm.cnt_hi[4] ),
    .X(net868));
 sky130_fd_sc_hd__dlygate4sd3_1 hold869 (.A(\u_alarm.cnt_hi[1] ),
    .X(net869));
 sky130_fd_sc_hd__dlygate4sd3_1 hold870 (.A(\max_q[2] ),
    .X(net870));
 sky130_fd_sc_hd__dlygate4sd3_1 hold871 (.A(\r_alarm_high_warn[1] ),
    .X(net871));
 sky130_fd_sc_hd__dlygate4sd3_1 hold872 (.A(\wr_data[25] ),
    .X(net872));
 sky130_fd_sc_hd__dlygate4sd3_1 hold873 (.A(_0681_),
    .X(net873));
 sky130_fd_sc_hd__dlygate4sd3_1 hold874 (.A(\r_sample_cnt[3] ),
    .X(net874));
 sky130_fd_sc_hd__dlygate4sd3_1 hold875 (.A(\ms_cnt[6] ),
    .X(net875));
 sky130_fd_sc_hd__dlygate4sd3_1 hold876 (.A(\wr_data[9] ),
    .X(net876));
 sky130_fd_sc_hd__dlygate4sd3_1 hold877 (.A(\min_q[6] ),
    .X(net877));
 sky130_fd_sc_hd__dlygate4sd3_1 hold878 (.A(\min_q[7] ),
    .X(net878));
 sky130_fd_sc_hd__dlygate4sd3_1 hold879 (.A(\r_i2c_cfg[3] ),
    .X(net879));
 sky130_fd_sc_hd__dlygate4sd3_1 hold880 (.A(\u_i2c.t[13] ),
    .X(net880));
 sky130_fd_sc_hd__dlygate4sd3_1 hold881 (.A(\u_tx.cnt[1] ),
    .X(net881));
 sky130_fd_sc_hd__dlygate4sd3_1 hold882 (.A(\ms_cnt[10] ),
    .X(net882));
 sky130_fd_sc_hd__dlygate4sd3_1 hold883 (.A(\min_q[3] ),
    .X(net883));
 sky130_fd_sc_hd__dlygate4sd3_1 hold884 (.A(\r_alarm_high_warn[10] ),
    .X(net884));
 sky130_fd_sc_hd__dlygate4sd3_1 hold885 (.A(\min_q[9] ),
    .X(net885));
 sky130_fd_sc_hd__dlygate4sd3_1 hold886 (.A(\ms_cnt[26] ),
    .X(net886));
 sky130_fd_sc_hd__dlygate4sd3_1 hold887 (.A(\min_q[10] ),
    .X(net887));
 sky130_fd_sc_hd__dlygate4sd3_1 hold888 (.A(\u_i2c.wd[4] ),
    .X(net888));
 sky130_fd_sc_hd__dlygate4sd3_1 hold889 (.A(\ms_cnt[18] ),
    .X(net889));
 sky130_fd_sc_hd__dlygate4sd3_1 hold890 (.A(\r_i2c_cfg[16] ),
    .X(net890));
 sky130_fd_sc_hd__dlygate4sd3_1 hold891 (.A(\r_i2c_cfg[17] ),
    .X(net891));
 sky130_fd_sc_hd__dlygate4sd3_1 hold892 (.A(\r_sample_period[17] ),
    .X(net892));
 sky130_fd_sc_hd__dlygate4sd3_1 hold893 (.A(\ms_cnt[28] ),
    .X(net893));
 sky130_fd_sc_hd__dlygate4sd3_1 hold894 (.A(\ms_cnt[2] ),
    .X(net894));
 sky130_fd_sc_hd__dlygate4sd3_1 hold895 (.A(\u_alarm.cnt_lo[2] ),
    .X(net895));
 sky130_fd_sc_hd__dlygate4sd3_1 hold896 (.A(\min_q[5] ),
    .X(net896));
 sky130_fd_sc_hd__dlygate4sd3_1 hold897 (.A(\min_q[15] ),
    .X(net897));
 sky130_fd_sc_hd__dlygate4sd3_1 hold898 (.A(\min_q[4] ),
    .X(net898));
 sky130_fd_sc_hd__dlygate4sd3_1 hold899 (.A(\wr_data[15] ),
    .X(net899));
 sky130_fd_sc_hd__dlygate4sd3_1 hold900 (.A(\r_sample_period[0] ),
    .X(net900));
 sky130_fd_sc_hd__dlygate4sd3_1 hold901 (.A(\u_i2c.bit_idx[0] ),
    .X(net901));
 sky130_fd_sc_hd__dlygate4sd3_1 hold902 (.A(\r_error_cnt[3] ),
    .X(net902));
 sky130_fd_sc_hd__dlygate4sd3_1 hold903 (.A(\min_q[0] ),
    .X(net903));
 sky130_fd_sc_hd__dlygate4sd3_1 hold904 (.A(\min_q[8] ),
    .X(net904));
 sky130_fd_sc_hd__dlygate4sd3_1 hold905 (.A(\rd_addr[4] ),
    .X(net905));
 sky130_fd_sc_hd__dlygate4sd3_1 hold906 (.A(\wr_data[23] ),
    .X(net906));
 sky130_fd_sc_hd__dlygate4sd3_1 hold907 (.A(\r_alarm_low_warn[6] ),
    .X(net907));
 sky130_fd_sc_hd__dlygate4sd3_1 hold908 (.A(\resp_st[3] ),
    .X(net908));
 sky130_fd_sc_hd__dlygate4sd3_1 hold909 (.A(\rd_addr[6] ),
    .X(net909));
 sky130_fd_sc_hd__dlygate4sd3_1 hold910 (.A(\r_error_cnt[2] ),
    .X(net910));
 sky130_fd_sc_hd__dlygate4sd3_1 hold911 (.A(\u_i2c.attempt[1] ),
    .X(net911));
 sky130_fd_sc_hd__dlygate4sd3_1 hold912 (.A(_2083_),
    .X(net912));
 sky130_fd_sc_hd__dlygate4sd3_1 hold913 (.A(\r_alarm_low_warn[1] ),
    .X(net913));
 sky130_fd_sc_hd__dlygate4sd3_1 hold914 (.A(\rd_addr[7] ),
    .X(net914));
 sky130_fd_sc_hd__dlygate4sd3_1 hold915 (.A(\r_error_cnt[6] ),
    .X(net915));
 sky130_fd_sc_hd__dlygate4sd3_1 hold916 (.A(\wr_data[30] ),
    .X(net916));
 sky130_fd_sc_hd__dlygate4sd3_1 hold917 (.A(_0686_),
    .X(net917));
 sky130_fd_sc_hd__dlygate4sd3_1 hold918 (.A(\ms_cnt[14] ),
    .X(net918));
 sky130_fd_sc_hd__dlygate4sd3_1 hold919 (.A(\r_i2c_cfg[6] ),
    .X(net919));
 sky130_fd_sc_hd__dlygate4sd3_1 hold920 (.A(_0174_),
    .X(net920));
 sky130_fd_sc_hd__dlygate4sd3_1 hold921 (.A(\wr_data[29] ),
    .X(net921));
 sky130_fd_sc_hd__dlygate4sd3_1 hold922 (.A(\r_sample_cnt[21] ),
    .X(net922));
 sky130_fd_sc_hd__dlygate4sd3_1 hold923 (.A(\r_sample_period[15] ),
    .X(net923));
 sky130_fd_sc_hd__dlygate4sd3_1 hold924 (.A(\r_alarm_low_warn[8] ),
    .X(net924));
 sky130_fd_sc_hd__dlygate4sd3_1 hold925 (.A(\r_alarm_high_warn[7] ),
    .X(net925));
 sky130_fd_sc_hd__dlygate4sd3_1 hold926 (.A(\ms_cnt[20] ),
    .X(net926));
 sky130_fd_sc_hd__dlygate4sd3_1 hold927 (.A(\hyst_q[6] ),
    .X(net927));
 sky130_fd_sc_hd__dlygate4sd3_1 hold928 (.A(\u_i2c.t[14] ),
    .X(net928));
 sky130_fd_sc_hd__dlygate4sd3_1 hold929 (.A(\r_alarm_low_warn[10] ),
    .X(net929));
 sky130_fd_sc_hd__dlygate4sd3_1 hold930 (.A(\r_sample_period[27] ),
    .X(net930));
 sky130_fd_sc_hd__dlygate4sd3_1 hold931 (.A(\max_q[7] ),
    .X(net931));
 sky130_fd_sc_hd__dlygate4sd3_1 hold932 (.A(\r_sample_period[30] ),
    .X(net932));
 sky130_fd_sc_hd__dlygate4sd3_1 hold933 (.A(\qstate[3] ),
    .X(net933));
 sky130_fd_sc_hd__dlygate4sd3_1 hold934 (.A(\resp_idx[1] ),
    .X(net934));
 sky130_fd_sc_hd__dlygate4sd3_1 hold935 (.A(\r_sample_cnt[6] ),
    .X(net935));
 sky130_fd_sc_hd__dlygate4sd3_1 hold936 (.A(\u_ema.x[14] ),
    .X(net936));
 sky130_fd_sc_hd__dlygate4sd3_1 hold937 (.A(\r_alarm_low_warn[2] ),
    .X(net937));
 sky130_fd_sc_hd__dlygate4sd3_1 hold938 (.A(\u_i2c.attempt[5] ),
    .X(net938));
 sky130_fd_sc_hd__dlygate4sd3_1 hold939 (.A(\u_tx.cnt[0] ),
    .X(net939));
 sky130_fd_sc_hd__dlygate4sd3_1 hold940 (.A(\min_q[12] ),
    .X(net940));
 sky130_fd_sc_hd__dlygate4sd3_1 hold941 (.A(\u_i2c.wd[1] ),
    .X(net941));
 sky130_fd_sc_hd__dlygate4sd3_1 hold942 (.A(\r_error_cnt[24] ),
    .X(net942));
 sky130_fd_sc_hd__dlygate4sd3_1 hold943 (.A(\r_sample_period[3] ),
    .X(net943));
 sky130_fd_sc_hd__dlygate4sd3_1 hold944 (.A(\u_tx.cnt[10] ),
    .X(net944));
 sky130_fd_sc_hd__dlygate4sd3_1 hold945 (.A(\u_rx.bitidx[0] ),
    .X(net945));
 sky130_fd_sc_hd__dlygate4sd3_1 hold946 (.A(\r_sample_period[2] ),
    .X(net946));
 sky130_fd_sc_hd__dlygate4sd3_1 hold947 (.A(\ms_cnt[12] ),
    .X(net947));
 sky130_fd_sc_hd__dlygate4sd3_1 hold948 (.A(\r_sample_cnt[23] ),
    .X(net948));
 sky130_fd_sc_hd__dlygate4sd3_1 hold949 (.A(\r_sample_period[1] ),
    .X(net949));
 sky130_fd_sc_hd__dlygate4sd3_1 hold950 (.A(\r_alarm_low_warn[13] ),
    .X(net950));
 sky130_fd_sc_hd__dlygate4sd3_1 hold951 (.A(\r_sample_period[24] ),
    .X(net951));
 sky130_fd_sc_hd__dlygate4sd3_1 hold952 (.A(\u_i2c.t[10] ),
    .X(net952));
 sky130_fd_sc_hd__dlygate4sd3_1 hold953 (.A(\r_sample_cnt[0] ),
    .X(net953));
 sky130_fd_sc_hd__dlygate4sd3_1 hold954 (.A(\r_alarm_high_warn[8] ),
    .X(net954));
 sky130_fd_sc_hd__dlygate4sd3_1 hold955 (.A(\r_sample_period[28] ),
    .X(net955));
 sky130_fd_sc_hd__dlygate4sd3_1 hold956 (.A(\u_alarm.cnt_lo[4] ),
    .X(net956));
 sky130_fd_sc_hd__dlygate4sd3_1 hold957 (.A(\ms_cnt[4] ),
    .X(net957));
 sky130_fd_sc_hd__dlygate4sd3_1 hold958 (.A(\u_rx.cnt[0] ),
    .X(net958));
 sky130_fd_sc_hd__dlygate4sd3_1 hold959 (.A(\r_sample_cnt[22] ),
    .X(net959));
 sky130_fd_sc_hd__dlygate4sd3_1 hold960 (.A(\ms_cnt[24] ),
    .X(net960));
 sky130_fd_sc_hd__dlygate4sd3_1 hold961 (.A(\hyst_q[8] ),
    .X(net961));
 sky130_fd_sc_hd__dlygate4sd3_1 hold962 (.A(\ms_cnt[0] ),
    .X(net962));
 sky130_fd_sc_hd__dlygate4sd3_1 hold963 (.A(\r_ctrl[0] ),
    .X(net963));
 sky130_fd_sc_hd__dlygate4sd3_1 hold964 (.A(\r_alarm_high_warn[11] ),
    .X(net964));
 sky130_fd_sc_hd__dlygate4sd3_1 hold965 (.A(\u_i2c.t[7] ),
    .X(net965));
 sky130_fd_sc_hd__dlygate4sd3_1 hold966 (.A(\r_error_cnt[12] ),
    .X(net966));
 sky130_fd_sc_hd__dlygate4sd3_1 hold967 (.A(\r_alarm_high_warn[9] ),
    .X(net967));
 sky130_fd_sc_hd__dlygate4sd3_1 hold968 (.A(\r_alarm_high_warn[13] ),
    .X(net968));
 sky130_fd_sc_hd__dlygate4sd3_1 hold969 (.A(\r_sample_period[8] ),
    .X(net969));
 sky130_fd_sc_hd__dlygate4sd3_1 hold970 (.A(\r_alarm_low_warn[14] ),
    .X(net970));
 sky130_fd_sc_hd__dlygate4sd3_1 hold971 (.A(\wr_data[12] ),
    .X(net971));
 sky130_fd_sc_hd__dlygate4sd3_1 hold972 (.A(\wr_data[11] ),
    .X(net972));
 sky130_fd_sc_hd__dlygate4sd3_1 hold973 (.A(\wr_data[9] ),
    .X(net973));
 sky130_fd_sc_hd__dlygate4sd3_1 hold974 (.A(\wr_data[15] ),
    .X(net974));
 sky130_fd_sc_hd__dlygate4sd3_1 hold975 (.A(\wr_data[10] ),
    .X(net975));
 sky130_fd_sc_hd__dlygate4sd3_1 hold976 (.A(\wr_data[13] ),
    .X(net976));
 sky130_fd_sc_hd__dlygate4sd3_1 hold977 (.A(\wr_data[14] ),
    .X(net977));
 sky130_fd_sc_hd__dlygate4sd3_1 hold978 (.A(\r_scratch[30] ),
    .X(net978));
 sky130_fd_sc_hd__dlygate4sd3_1 hold979 (.A(\wr_data[9] ),
    .X(net979));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input1 (.A(rst_n),
    .X(net1));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input2 (.A(rx),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input3 (.A(sda_i),
    .X(net3));
 sky130_fd_sc_hd__clkbuf_4 load_slew117 (.A(net116),
    .X(net117));
 sky130_fd_sc_hd__buf_4 load_slew120 (.A(net119),
    .X(net120));
 sky130_fd_sc_hd__buf_2 load_slew124 (.A(net123),
    .X(net124));
 sky130_fd_sc_hd__clkbuf_4 load_slew126 (.A(net125),
    .X(net126));
 sky130_fd_sc_hd__clkbuf_4 load_slew130 (.A(net129),
    .X(net130));
 sky130_fd_sc_hd__clkbuf_2 load_slew161 (.A(_1721_),
    .X(net161));
 sky130_fd_sc_hd__buf_4 load_slew169 (.A(net168),
    .X(net169));
 sky130_fd_sc_hd__buf_4 load_slew172 (.A(net171),
    .X(net172));
 sky130_fd_sc_hd__buf_4 load_slew177 (.A(_1876_),
    .X(net177));
 sky130_fd_sc_hd__clkbuf_4 load_slew209 (.A(net208),
    .X(net209));
 sky130_fd_sc_hd__clkbuf_4 load_slew211 (.A(net210),
    .X(net211));
 sky130_fd_sc_hd__clkbuf_4 load_slew214 (.A(net213),
    .X(net214));
 sky130_fd_sc_hd__clkbuf_2 load_slew217 (.A(net216),
    .X(net217));
 sky130_fd_sc_hd__buf_4 load_slew220 (.A(net219),
    .X(net220));
 sky130_fd_sc_hd__buf_2 load_slew222 (.A(net221),
    .X(net222));
 sky130_fd_sc_hd__clkbuf_4 load_slew224 (.A(net223),
    .X(net224));
 sky130_fd_sc_hd__clkbuf_4 load_slew226 (.A(net225),
    .X(net226));
 sky130_fd_sc_hd__buf_4 load_slew228 (.A(net227),
    .X(net228));
 sky130_fd_sc_hd__clkbuf_4 load_slew231 (.A(net230),
    .X(net231));
 sky130_fd_sc_hd__buf_4 load_slew234 (.A(net233),
    .X(net234));
 sky130_fd_sc_hd__clkbuf_4 load_slew237 (.A(net236),
    .X(net237));
 sky130_fd_sc_hd__clkbuf_4 load_slew240 (.A(net239),
    .X(net240));
 sky130_fd_sc_hd__buf_2 load_slew242 (.A(net241),
    .X(net242));
 sky130_fd_sc_hd__buf_2 load_slew244 (.A(net243),
    .X(net244));
 sky130_fd_sc_hd__clkbuf_4 load_slew246 (.A(net245),
    .X(net246));
 sky130_fd_sc_hd__buf_4 load_slew249 (.A(net248),
    .X(net249));
 sky130_fd_sc_hd__buf_2 load_slew252 (.A(net251),
    .X(net252));
 sky130_fd_sc_hd__clkbuf_2 load_slew255 (.A(net254),
    .X(net255));
 sky130_fd_sc_hd__buf_2 load_slew257 (.A(net256),
    .X(net257));
 sky130_fd_sc_hd__buf_2 load_slew259 (.A(net258),
    .X(net259));
 sky130_fd_sc_hd__buf_4 load_slew261 (.A(net260),
    .X(net261));
 sky130_fd_sc_hd__buf_2 load_slew264 (.A(net263),
    .X(net264));
 sky130_fd_sc_hd__clkbuf_2 load_slew266 (.A(net265),
    .X(net266));
 sky130_fd_sc_hd__buf_4 load_slew268 (.A(net267),
    .X(net268));
 sky130_fd_sc_hd__buf_4 load_slew272 (.A(net271),
    .X(net272));
 sky130_fd_sc_hd__buf_4 load_slew275 (.A(net274),
    .X(net275));
 sky130_fd_sc_hd__buf_4 load_slew278 (.A(net277),
    .X(net278));
 sky130_fd_sc_hd__buf_4 load_slew280 (.A(net279),
    .X(net280));
 sky130_fd_sc_hd__clkbuf_4 load_slew283 (.A(net282),
    .X(net283));
 sky130_fd_sc_hd__clkbuf_4 load_slew288 (.A(net287),
    .X(net288));
 sky130_fd_sc_hd__clkbuf_2 load_slew290 (.A(net289),
    .X(net290));
 sky130_fd_sc_hd__clkbuf_4 load_slew292 (.A(net291),
    .X(net292));
 sky130_fd_sc_hd__clkbuf_4 load_slew296 (.A(net295),
    .X(net296));
 sky130_fd_sc_hd__clkbuf_4 load_slew300 (.A(net299),
    .X(net300));
 sky130_fd_sc_hd__clkbuf_2 load_slew303 (.A(net302),
    .X(net303));
 sky130_fd_sc_hd__clkbuf_4 load_slew306 (.A(net305),
    .X(net306));
 sky130_fd_sc_hd__buf_2 load_slew310 (.A(net309),
    .X(net310));
 sky130_fd_sc_hd__clkbuf_4 load_slew313 (.A(net312),
    .X(net313));
 sky130_fd_sc_hd__clkbuf_4 load_slew315 (.A(net314),
    .X(net315));
 sky130_fd_sc_hd__clkbuf_2 load_slew318 (.A(net317),
    .X(net318));
 sky130_fd_sc_hd__clkbuf_2 load_slew320 (.A(net319),
    .X(net320));
 sky130_fd_sc_hd__clkbuf_4 load_slew322 (.A(net321),
    .X(net322));
 sky130_fd_sc_hd__buf_2 load_slew324 (.A(net323),
    .X(net324));
 sky130_fd_sc_hd__buf_2 load_slew326 (.A(net325),
    .X(net326));
 sky130_fd_sc_hd__clkbuf_4 load_slew329 (.A(net328),
    .X(net329));
 sky130_fd_sc_hd__buf_2 load_slew331 (.A(net330),
    .X(net331));
 sky130_fd_sc_hd__buf_4 load_slew333 (.A(net332),
    .X(net333));
 sky130_fd_sc_hd__clkbuf_2 load_slew336 (.A(net335),
    .X(net336));
 sky130_fd_sc_hd__clkbuf_4 load_slew340 (.A(net339),
    .X(net340));
 sky130_fd_sc_hd__clkbuf_4 load_slew344 (.A(net343),
    .X(net344));
 sky130_fd_sc_hd__buf_4 load_slew347 (.A(net346),
    .X(net347));
 sky130_fd_sc_hd__clkbuf_4 load_slew350 (.A(net349),
    .X(net350));
 sky130_fd_sc_hd__clkbuf_4 load_slew352 (.A(net351),
    .X(net352));
 sky130_fd_sc_hd__buf_2 load_slew354 (.A(net353),
    .X(net354));
 sky130_fd_sc_hd__buf_2 load_slew46 (.A(net45),
    .X(net46));
 sky130_fd_sc_hd__buf_4 load_slew49 (.A(net48),
    .X(net49));
 sky130_fd_sc_hd__buf_2 load_slew67 (.A(net66),
    .X(net67));
 sky130_fd_sc_hd__clkbuf_2 max_cap101 (.A(_0117_),
    .X(net101));
 sky130_fd_sc_hd__clkbuf_2 max_cap102 (.A(_0117_),
    .X(net102));
 sky130_fd_sc_hd__buf_2 max_cap113 (.A(_2461_),
    .X(net113));
 sky130_fd_sc_hd__buf_2 max_cap115 (.A(_2290_),
    .X(net115));
 sky130_fd_sc_hd__buf_2 max_cap148 (.A(_2263_),
    .X(net148));
 sky130_fd_sc_hd__buf_2 max_cap164 (.A(_1675_),
    .X(net164));
 sky130_fd_sc_hd__buf_1 max_cap185 (.A(_0812_),
    .X(net185));
 sky130_fd_sc_hd__clkbuf_2 max_cap32 (.A(_1706_),
    .X(net32));
 sky130_fd_sc_hd__buf_2 max_cap33 (.A(_0807_),
    .X(net33));
 sky130_fd_sc_hd__buf_2 max_cap80 (.A(_0909_),
    .X(net80));
 sky130_fd_sc_hd__clkbuf_2 max_cap84 (.A(_0121_),
    .X(net84));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output4 (.A(net4),
    .X(alarm_hi));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output5 (.A(net5),
    .X(alarm_lo));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output6 (.A(net6),
    .X(scl_oe));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output7 (.A(net7),
    .X(sda_oe));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output8 (.A(net8),
    .X(tx));
 sky130_fd_sc_hd__buf_1 wire100 (.A(_0862_),
    .X(net100));
 sky130_fd_sc_hd__buf_1 wire12 (.A(net13),
    .X(net12));
 sky130_fd_sc_hd__buf_1 wire13 (.A(_1798_),
    .X(net13));
 sky130_fd_sc_hd__clkbuf_2 wire145 (.A(_2269_),
    .X(net145));
 sky130_fd_sc_hd__clkbuf_4 wire175 (.A(net174),
    .X(net175));
 sky130_fd_sc_hd__clkbuf_2 wire176 (.A(_0810_),
    .X(net176));
 sky130_fd_sc_hd__clkbuf_4 wire22 (.A(_1152_),
    .X(net22));
 sky130_fd_sc_hd__clkbuf_4 wire285 (.A(net284),
    .X(net285));
 sky130_fd_sc_hd__clkbuf_4 wire298 (.A(net297),
    .X(net298));
 sky130_fd_sc_hd__clkbuf_4 wire308 (.A(net307),
    .X(net308));
 sky130_fd_sc_hd__clkbuf_4 wire338 (.A(net337),
    .X(net338));
 sky130_fd_sc_hd__clkbuf_4 wire99 (.A(net98),
    .X(net99));
endmodule
