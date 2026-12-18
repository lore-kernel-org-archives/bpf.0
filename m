Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595558;
	b=fYPR+EzC2+q0sUR9JyvHfUd35CtdG7S0fVRqEkbTKB1h3UqixQUX5V+eKA5aiOfiFfOP
	 a9U2HeuPfYIwSwCfae3XPa4+36DaiqLgd1+IRw0dBmj9dl/vfx+fAcg3Y5gp2DmoeRkIf
	 qM/EWBueLIzgxTXWoI8LNOnhJlEE5g3qayIqTLB3jR/zdn2dIq4Un94bB4KWN8Qizg4pG
	 1i42Mn5Sx6wSjakDgVRI+mN5ba0fWLI3Iw3z6lm1GvIGoxsX24vPQztRQWEa3NOqj5/DM
	 mgHLJRzfJQJ04tCU9Le5H2yXrDEpCN07MP++1iIQDxJ/K/uxQ05LyVa30BZ2rHRDs6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595558;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=F+EzJZF9+j0H2wLiqHied5q1Ae386ximDNyk0z1gCSo=;
	b=w6KuiXnbBRvzGfY9kInlI+wBLRQPlclLMKDYqYSFmIA0XfHwuDkD0hIfZTDPTcSCkUrO
	 tKOQLJ+1EKNtgPL6hYt09fnWdbj4X0IqjTwgBZDIKvpEJkhjWCKN3uGDUTE82Sl1EZba+
	 djQONnR+N/6srH4DypKTID03ZFqrpu/969G3ErPAW4dkbS3HmCzMe6KT8A4qfkASB80co
	 I80uoioG3xt3PqKLzmrUO/f3DZfIIroCcngf1Xgxk1gp81sjQEbRRL7dmsA0AHiacoaKl
	 8/2lxZ97h2QTeafPFHrymG+7frZ9StRcclFWNdic/BKMnUhzlbCDTxCZ5FvSAj4Dn1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WQSskiEj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AA8606A32D;
	Fri, 18 Dec 2026 12:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46AA8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WQSskiEj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797595559; x=1829131559;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=F+EzJZF9+j0H2wLiqHied5q1Ae386ximDNyk0z1gCSo=;
  b=WQSskiEjaHov5upM4LFVBvgyBS8q8JfXhPd8NC3VPHnKI4XtlgDcmfmY
   a8DLd1waVrWwq3/0k6WGXdqArwmvyCwNLb87/zIRxY6tD9JPOdy7awpP1
   lkUvyW75WWn5BDGqlV0s1LAIjVtV/PS7eeQayknwEmoDyKdfr4WPxvPCG
   oW/bg4DJcmdZYs+XiSfb7sGVNVJmz7Hu/mhtnfs28bkgMZ9Bqf0vBh9Lu
   X1jFUGjAACvCDn5SNoJ7oTPMucwELj7AMrzkG4jwpN7GB0r63mAt1WPgL
   izl1i4W0cHxX8ONoNNl/xwxOD0W4oAwRxpeEwvuoKUNThvFR8Ad3OyRQx
   g==;
X-CSE-ConnectionGUID: JbEb2iK6S/mYAQCIfbQMog==
X-CSE-MsgGUID: h6FMxwaOQE2BxzKYRPY0KQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6757064"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6757064"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:05:57 -0800
X-CSE-ConnectionGUID: 8aZBtkdnSyWHvysI0PO0IQ==
X-CSE-MsgGUID: lk0Y4Q9fRuusY1KI3MS8PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18049782"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:05:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:05:56 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:05:56 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.52) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:05:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T3ev9/phhSKSlICjdy4r4ycS3eLZKrK0l0+AK1UMq3QzCcGNYNOWKuPDRpV2aizOAmwXyfmsWaUxvyMg7dFAtM8E1QchE0LTlJ400JsGBdvNswuKz+SI9tfbWM6wNDKt0HBFbJNWPn4gHHx8279FnJICv0Q3FduqC6lYpobCYTeHY3oStpAgLJukNcHUFMlfFUIYTAfWEjO4QCOBOIZljEkVlUz8adhhIQ1X/Gp6HBtoXAmMrtk1UudCVNq5GWKZDUg8N5hU+uGVNGef/SXjgL8VEbVSkSZRl+sZHry7LeAByrumwrzpQIjiZZJxfOBI/89PwdrsntowyAFst4zUbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F+EzJZF9+j0H2wLiqHied5q1Ae386ximDNyk0z1gCSo=;
 b=F0miE9ATg/bosg9GWq8TLTGay7QS+V3jdZCfR0R7N3JVaXo/k8504ULLICVGRBgO9dHiTdQ4gZDNRsUTExTgx70z45dRFl4TCrb38FE9Z2Low2zegBaueds9nJyStnY647XwEA9y2DWNwRjCBjHeWbdkY15EIH/VA6u53b+Hq9YtQZdrJbdYsD4ZQ7GS3IR13TwwDcSZs0U1Ah3Iref7NrGgZLhOHl1EqTRsB9sXZbooNVxyAUC87jnIV82pT3WsMMEr6KkI56VFAa4+1ObeqCL7dahZev5ZZmOgh/U/0aL6cVQKsPjwLe+FPPjsrNGKYHUWd/AZ+rWLvNzoRoTClg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY5PR11MB6185.namprd11.prod.outlook.com
 (2603:10b6:930:27::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:05:46 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:05:46 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "bpf@vger.kernel.org" <bpf@vger.kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
	"Karlsson, Magnus" <magnus.karlsson@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, =?iso-8859-1?Q?Bj=F6rn_T=F6pel?=
	<bjorn@kernel.org>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder
	<gerhard@engleder-embedded.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
	"Keller, Jacob E" <jacob.e.keller@intel.com>, Jeroen de Borst
	<jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>, "Praveen
 Kaligineedi" <pkaligineedi@google.com>, Sriram Yagnaraman
	<sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, Roger
 Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David
 Carlier <devnexen@gmail.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
Subject: RE: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Topic: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Index: AQHdjlabgDB1AhsSFEyWMV3zIa4BkLdis4DQ
Date: Fri, 18 Dec 2026 12:05:45 +0000
Message-ID: <CH3PR11MB5668954375DB0C298D7F8F56B5E55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217184316.28888-11-gsmecher@t0.technology>
 <20261217184316.28888-13-gsmecher@t0.technology>
In-Reply-To: <20261217184316.28888-13-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY5PR11MB6185:EE_
x-ms-office365-filtering-correlation-id: 4697e846-a510-4df2-5081-08df5cff3f64
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261022115727099003|261022105027099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: KedYM5R4MqRdmEGH2dyX7HG11OPFzR7v4RrlpREyBunq2KggGXLmwSgFQsMFQ6OX9c1CZMR4Y6m8fFGmHG9Vi1fO1xkT/j7p/PE8mK4NtjaZHXqFTGsPXeicxXLDHo1Eag6qfl+I9UmJmEDQUy0k9tG33rOFvsmCW3OqARfCcyg5C/1x6aU9XWJVFOZLewGb1D3SmvPoI6DQ4yMCctLwI+vBKr4QXEzGXudfNKgPbULMKuLUx1AXPVnCmYm+j4qJrHYUA0BxKlBoLTdzdq3Oq/p7hAVAfipIw8wPoyHxIRFSdY+LfHCZjWc053Nfd/odZck8YnQbPm/FEX+2bl/L5t1l3sbjNTxubXobZCZ/NlW6ScIlNXnlSX/KAJjXZtEZlONDGnFwsr9/EGRW0Je08uqf+OzIh+dkhMGgDoFrGx8BlpEwIjlV890vTKddnAlvW38nhmmJmqftvSuBeOXwsn9Phc2plU5pMbxE0zmoFWF0kxUwx1QGCDm4w9d3xqH3Y9hNI5hk6ODd3baI/9GyxDQwuLFZEfb53sacsRxC6dJ8tHwL56+p0vFHrCeV+dwH9BXgmJpDpMjE6JKTfnChdqO+ZsI4NpeUh1xKltqH/ynHYD9qPo2dI4Iey3HXxKMEdlqI+2VnDteBLN0aMHAONi4uhpTRdiJBLuUglIWFI1n7gOQxj4p6YdJUTElyl/zRacmD/vyG4YVdxJxhuXmwEfBRLenIydvLxqBG8GKJmZw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022115727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?CV+k4Mq4BdjiFxp7V48zTfWS3AMSnD0fmD41dmBC85su3wp5c6Fa1OHwDY?=
 =?iso-8859-1?Q?lPOS99fp3AfbiEN4KLLS8Co0CffbNd0v/Zt0IQDo5x1H0KIEzn1Y+79S7h?=
 =?iso-8859-1?Q?wjPW+mB230uL0+qCnwBZ+DOSaEyn1mQcm9lDjRc6z+TXUe0+xdIwjz2vak?=
 =?iso-8859-1?Q?XucxLJsJMHRQGWJEjHw7b3hieUGN+GU/AwUveddO/VJbAv4eAPHmp9tVXi?=
 =?iso-8859-1?Q?0yI/P8+nz8d6PyItWbOZT6wzq+QI0csqjHY3ZGv5F1MF6/c89l0omGlK58?=
 =?iso-8859-1?Q?KUf+e12xipRc6ucqO6E/pUQt7orlV0a6JAusq7EQD5xbngSk6Q51IJeZ08?=
 =?iso-8859-1?Q?WmRD2BJRuYhIQDn8+w4YlQIlOZgiYduG4D7JhjrmrvCauSFVPQe4dbScAr?=
 =?iso-8859-1?Q?Xjw4Gwn9g0RQU7K6Ujbu+nq9YY8re6x5fPiH3n+Vj63tbAoCzPAuo468Ta?=
 =?iso-8859-1?Q?gGiuk1VsDLtir1kX6Gs+yx0SoE9uUgizThJLCNi7h5WF3QmyJwSb/ZFR0W?=
 =?iso-8859-1?Q?5viJTyo8WZYkZ0BWhmZnaHcoe4R+vCArH5zcJycl1bwh0ngRoeziMczjwJ?=
 =?iso-8859-1?Q?Dl0SVmElfznjqKTxuFUHBz6n5z6AJozyrq4rAVJrwKfuhojeJFEbaAneNr?=
 =?iso-8859-1?Q?BA8MKgGa/bsSvRkD+Ygxlb6+bjCTfk4i6gJIdT/XOOEsXegkjc6K6MuvwO?=
 =?iso-8859-1?Q?sQ6M04Vo9ZDpIs4bOfmXz90ibleVBdMxBLky3H7xV7e5QbQX1L02lAzlI5?=
 =?iso-8859-1?Q?LsNuM9+v/RG/9y9EFeR+FlmFbW89xZsHTpVTHa8DUhIvN8ElfUj/B84qx2?=
 =?iso-8859-1?Q?H7QiA46HhOSYjpTGIxCI5QcCXmiaMLOe9qJSyw3hwV7z0xWCkSSSaXv2/f?=
 =?iso-8859-1?Q?+rDfuuldplEuXkwUQcD5zSF4MDk1aAyRgX6W2UpMkhLxQB3lHoK/bxwR2D?=
 =?iso-8859-1?Q?pdl5IBjDllV5OBU839bpZoO+FuuYp4wyaGOIb8K75GoZ/Na6uohwOUbXnH?=
 =?iso-8859-1?Q?TffuvliKEL7ktWXZELUZutwkz69c6hoK7inoIShqETYas6LIfn78BVwgpz?=
 =?iso-8859-1?Q?pGlE6uiHj2E/BmnKW+qO66ioS90iQQWxrVRvrQRsa7JTdoGv2PHSKwjKBl?=
 =?iso-8859-1?Q?IeR7HHP3AhVqXFg0xjNThRbk5+l5J83nNiajw76nOfOk4kgQIoMF2LS8bZ?=
 =?iso-8859-1?Q?3XSIvdd0aB1fVb2sBSdkDfXw0nlPVZaJ1O3mukA2/9AIzkBP7x1pAYWejz?=
 =?iso-8859-1?Q?8Kwp+nJxNgCXLsbBIXFHOnZgQC4WnoTjrTSLORtvSMPmlfT0kUtTmV5NDm?=
 =?iso-8859-1?Q?Et6Lp9VsewfrkCuZMBzGqMEOLhB8kKW5QCb0rM89SWhsbgYdMh6uETbsB6?=
 =?iso-8859-1?Q?D49y2P6uPpV7oJOrDSAbmcvvqb1aI0V4VAuMrzOiv8ytQh0lMQiDsin2cU?=
 =?iso-8859-1?Q?LJkVF+3CR6samvgANuPOzp8I4tuDgtBEmzoy9X4X617krvJyci4Klr9a2H?=
 =?iso-8859-1?Q?BbOyHVVIiFHCz8NO6QZejpBzlBCcrxprNdRekScbS2/iBd75fYmNOLznxj?=
 =?iso-8859-1?Q?ip/T/nb23TIaa5l9Ww8kS3tT/WgTAGNQiYlzrz1VttOhP3Mse5P7Y74QE2?=
 =?iso-8859-1?Q?RorW9HHhFbB2qEdIq1axhb+r4B3gKeSBxGTtGk8n1knyJr3IjjpYflyA3W?=
 =?iso-8859-1?Q?iQuPJ0Ut7T/b4N47xHB6/msKQCoc1R2A6mITQEVFvniZsCHG93FUzsrsOn?=
 =?iso-8859-1?Q?94fG1pjkuW4QY0TkDW+j7MlL1UyTXAr62GWKvo4fkGpm0mGaqd8nmb4Yt3?=
 =?iso-8859-1?Q?dvigMg1rZ2BrJvdWYHLkk9IMoVd+F2I=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DTHClbe3vCS677NLtMuqfVXknAjBx+zy2iUglRqpfmkRDoBlncS2m4E6AOF9wF82TULSru+J5KeI51p9pVKK/iJjZCvp/jb9z7qFMBI6+WhuhddfVH2PYJPUpFjQst6HNFKo1Eh7TzxPTw55/sfEtQnZRXR8wWJr4RaSXze0EiueDCTkZreMdijM3jgeobbOtN0qWrS413kyRhvLYMeyf2dT08WBMNxdCjifXCQ9uAxwLf6ddrq0yVugDsPv1T/ETM3whDaWCtZdXeP/rq1iZ+6Uztq6sER4+cL3SRrskRbRU3QpjzkaTndWsSapsepUj35SYqjNI8Vg/Cfdjtb+qQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4697e846-a510-4df2-5081-08df5cff3f64
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:05:45.9584
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KDimRM/J4GlvnSx2V1yfMICYM2R4KvTJO8GOcL8IgTqekW5XE0aUnpqDTaAkqonVzeP80RhwQTToazmEBCTbGc3VHIABQe5bezYWSH/qs8Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6185
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
> Sent: Thursday, December 17, 2026 7:43 PM
> To: netdev@vger.kernel.org
> Cc: bpf@vger.kernel.org; Daniel Borkmann <daniel@iogearbox.net>; John
> Fastabend <john.fastabend@gmail.com>; Stanislav Fomichev
> <sdf@fomichev.me>; Martin KaFai Lau <martin.lau@linux.dev>; Alexei
> Starovoitov <ast@kernel.org>; Andrii Nakryiko <andrii@kernel.org>;
> Eduard Zingerman <eddyz87@gmail.com>; Kumar Kartikeya Dwivedi
> <memxor@gmail.com>; Song Liu <song@kernel.org>; Yonghong Song
> <yonghong.song@linux.dev>; Jiri Olsa <jolsa@kernel.org>; Emil Tsalapatis
> <emil@etsalapatis.com>; Ihor Solodrai <ihor.solodrai@linux.dev>; David
> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>;
> Willem de Bruijn <willemb@google.com>; Simon Horman <horms@kernel.org>;
> Jesper Dangaard Brouer <hawk@kernel.org>; Karlsson, Magnus
> <magnus.karlsson@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Bj=F6rn T=F6pel <bjorn@kernel.org>; Nguye=
n,
> Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> intel-wired-lan@lists.osuosl.org; Joshua Washington
> <joshwash@google.com>; Harshitha Ramamurthy <hramamurthy@google.com>;
> Gerhard Engleder <gerhard@engleder-embedded.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Ruinskiy, Dima
> <dima.ruinskiy@intel.com>; Keller, Jacob E <jacob.e.keller@intel.com>;
> Jeroen de Borst <jeroendb@google.com>; Kurt Kanzenbach
> <kurt@linutronix.de>; Praveen Kaligineedi <pkaligineedi@google.com>;
> Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>; MD Danish Anwar
> <danishanwar@ti.com>; Roger Quadros <rogerq@kernel.org>; Meghana Malladi
> <m-malladi@ti.com>; David Carlier <devnexen@gmail.com>; linux-arm-
> kernel@lists.infradead.org
> Subject: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy
> XDP_TX fails
>=20
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If i40e_xmit_xdp_ring() then fails, because
> the ring is full or DMA mapping fails, the copy is leaked. Free it.
>=20
> Compile-tested only.
>=20
> Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> index ce56fb32bcb9..2a51fd482033 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> @@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame
> *xdpf,
>=20
>  int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring
> *xdp_ring)  {
> +	bool zc =3D xdp->rxq->mem.type =3D=3D MEM_TYPE_XSK_BUFF_POOL;
>  	struct xdp_frame *xdpf =3D xdp_convert_buff_to_frame(xdp);
> +	int ret;
>=20
>  	if (unlikely(!xdpf))
>  		return I40E_XDP_CONSUMED;
>=20
> -	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
> +	ret =3D i40e_xmit_xdp_ring(xdpf, xdp_ring);
> +
> +	/* With zero-copy, xdpf is a copy: free it */
> +	if (unlikely(ret =3D=3D I40E_XDP_CONSUMED) && zc)
> +		xdp_return_frame(xdpf);
> +
> +	return ret;
>  }
>=20
>  /**
> --
> 2.47.3

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
