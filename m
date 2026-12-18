Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595606;
	b=tuF790pDIaJXqQE5D7vYRBGQ2vcV24GD9bJsDEp10mVB3D5ze9h9jeQwFO1KFQb3DZwE
	 ps4ZLLVzUl4TNGsruyZb20sdvvHAu1IGy6p0BZSDFd2zmEdbYfFumqBr4ugYtI/cIil04
	 1XETulIz1LfO1IQvAlP6ImTVYe7YUsdSZ1hpIykjvuWQDecBP3l1oF74KiMGu54lNJuha
	 ZfwYu84ZKE8VQ4uIcI50dSEPa6AVf+qYXN6RlsoAT/IWhFtZIX0BR+6Kgt4mo7OL2AD9e
	 mvA+pLyKmePdkUqz2TjMiwR8y7shxGgbZdbezJ5HvgO1e18ib8Hkfe/2pOGOTImAPQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595606;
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
	bh=C3YKYxb4z8dr3OShavd/3EBRb6cz0L3H75LTOiCIdnk=;
	b=Y85ZQ2CTnWvzDQXSB4LEZ0u1mqMQq2el4tsGuvm1tKS435jI+I+8qQ2uvMUXtyXX6JJl
	 aqsZOc/tXQ72gboJ95hilq5M6IOdD3H8DpgiQyIvJaME7ew6oEG1z0b7VFiuxk2Qvo8M7
	 jjFbo5srVumpoVoaa9mmunzY2xC4M8iBF5ImBzk3VwfM7w8imAORQAuVIZW56TUCSi9U/
	 gyOjtOa5SexePQxiMUyJXkOnXZTmxlfhhDOBPomRDpIc9Pnvl4UZPjUrfCRc4RdGLSob5
	 OGiO32nVFZzFSHDA1BhaF+dEPLWiPaLc6ufi3KM8E/8sllvUCEwahh5ZVS2VljR7RJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UJhaW6hZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A04B606A32D;
	Fri, 18 Dec 2026 12:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A04B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UJhaW6hZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797595606; x=1829131606;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=C3YKYxb4z8dr3OShavd/3EBRb6cz0L3H75LTOiCIdnk=;
  b=UJhaW6hZDIixMiVFyhP1T6uC5jcjlYAzLIdNll9auadflZBUUc5/1VAC
   HPWNAbLjFmQL1mJkjPPx0nwkIJ0YGg1AuBU1MHLOW+g4Y+7r7b8u0BpST
   GvX3G6F0a8MTP90srAEOo7B6BjHbUgJ+PUE4dt7rnGuQ9bxZJ0WKxpsOT
   jXOX1LQx1L0zAzWnUuv0MehC/CtqkBpI5amsucLhm9qik7Slpsz7NoC3t
   f2WfEbjxNuRdQTaFQi7xESqHR8rE+yoxurMbhMx2gT0ocd0vIBqe+64dj
   pAq+iJO96HUOuljCptg+J+c2XPmKC7n3YdUhnMjg6+AGwDsJC4lgUH/FC
   A==;
X-CSE-ConnectionGUID: klklN63PQZ+trea+5C875w==
X-CSE-MsgGUID: cjXHyPRHQaW+s4mqztYBpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6725071"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6725071"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:06:45 -0800
X-CSE-ConnectionGUID: eSQ4b33AQR+8g6e+dyAusw==
X-CSE-MsgGUID: hyw19SG2TCuXw36zljs4oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18746363"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:06:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:06:44 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:06:44 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:06:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g0raNwSifEpUTTKLf7/Y9IxzKIC+Mbo/nZQ97rkLoQc8es02TVgSL3PWfJmtZex1/Gx3PzXuVerNluRY80NmF4xd3h1y5E6OAkoayFq/SpR8BwUSCBaue7Hh0DK3FQd4Qi6O8UmeSz164YedD74AJ9l0qQkPg+Q1TL6A2xt7oGFUloNyjn2jX4nTkMbwt0wPrAZX2rO/v0bPCPJENz3naP5HirHjnnAqj0yBSGQvlGYRCWhYXlT3hLzXGrzQC72LUwISMb7gqTrFA0PiYy9NTAG8Y+4c0YpwWIGAxXTsgOM6544OcPRpd/LheKjwvo22PCYkmgY/4ZelIQh/jKpHyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C3YKYxb4z8dr3OShavd/3EBRb6cz0L3H75LTOiCIdnk=;
 b=iazLvufIWi4xFg33O0f7UqS+TwlCG6IVw40gu0zo9WM5ZF6IdiQzvjMXZbgjok5K+KisSTXuoS8GYaYP3ITNWEb9tHQR0Un/D9DbVyCmTb6wKim5tcB1VUSaMDipso+Ab2r6sq65MU53xmSEMi8zfIIuO42rld6Te0kjyY4m7pvdhebYymZ8qn6yCSs/TpUdUeNZclwLOinxMRph3076lr2PSY2VxKd9SeIQLg/SvyS5JOMwUElFYUGIs/gijdQ2vsHDjv39Tk9Kca6iaedv1Jiriax1qYd+ceIJKGNVwfaznfRyUtq97clEmVcZA49zqNwnhf8lQ1AjvvneVGVvhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY5PR11MB6185.namprd11.prod.outlook.com
 (2603:10b6:930:27::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:06:40 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:06:40 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, "Keller, Jacob E"
	<jacob.e.keller@intel.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, Michal Kubiak <michal.kubiak@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
	<sdf@fomichev.me>
Subject: RE: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Thread-Topic: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Thread-Index: AQHdjld1zskqQAGiB0m+05riSqhA4Ldis8KQ
Date: Fri, 18 Dec 2026 12:06:40 +0000
Message-ID: <CH3PR11MB5668959A071DB10264BC5B2EAFE55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217184937.29985-2-gsmecher@t0.technology>
In-Reply-To: <20261217184937.29985-2-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY5PR11MB6185:EE_
x-ms-office365-filtering-correlation-id: 8b4475d0-fa19-43fe-9e1a-08df5cff5ff1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261021135927099003|56012099006|11063799006;
x-microsoft-antispam-message-info: CgWClyFF6z/pCfeG/yDUw4TDI+HH+xcdstEDRn9M1AP7Eq3/umdBChqQGxLZjEbOWiUGoa0L6wRmnkc0oRI3frnpF3zY6iEWLEcS0wseWH/7QCWXrTuhKhnXBc1FM2kxj7yUpVUQgtLl0axSvQSJ5ceqVPKEjsrs4px0I5sXuwy4BEc02nfqYsMOr/bttUMFczbvnVh0dK6cZuY+V2F2Qb0kUGgUFr7i05eR7YNbJlg8QLS2OvjvoJ7IxaCfgZjb4wy6u9VhytATfLgwiKOGKKxxLkOBYxFUIeSC8YKB8FYuFrmVMDOYu4/HVk0SuNv4dv7DWjwP41Kj26obvU4UldOkxwe+q4K52bWNWaX/euveWhKkA1OWc3kxedtdi8gCNIi/ZZvPz85k1iQaCi+I7o02ZWTxUpQFiCjDJijkrpaEi8DiWx6ht4gfJdu07exF1FSBJMtiT081fj8Ju4TdFblCxldSNqdtBkmml7L5eESaNghJ6ptL1wGl8kBhydBE43v8QoCZ6ExBntac8zOiMGyAdSAc33GA6WFDD02lCWH3AmOTZemQNLLGpmWYdXtybQ4nkq1gbbq+TnNjQFRqT/nf/xPQAglV7am0dU0kRCrlHYEYCG9nqJcaMlx2e7UbJt1Y00P+plbbkUZ+0qc+nf+FIkLUkephkNEFErJ5Jk/wFxgJj1omCbnIhzc5vjHbJ+oep7Xe4EaK5jiRtR+hTPaCllX7R0qUm1UDJNYTEUg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021135927099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?aIb9oARbtOkmoMfEaEOijUhk7/L3kBlAoIWtOuqqXXU7a+W6zsBHcFgpY7vi?=
 =?us-ascii?Q?0FFd0tKqIJIAGtJqhVWMSgaYjDWDeLYm209umeFBYqeja9osJGmilu6KZ+aX?=
 =?us-ascii?Q?gA8B66cvmCJvCrH7SH4IO9jWi2EyzVvVBP4RBNydp315K9vyp2GqCuvYPU2z?=
 =?us-ascii?Q?02WQVb6rNFOt4L5JBAA23HGSoV3ljCo0XxqnDsHiBkitNS/tOprtVdR20AO0?=
 =?us-ascii?Q?HdLrkEUZVjJgvCvavJuN/cmqg7g1cZF1FIXQb+L50n1Oztol/9wkVTlVoo0X?=
 =?us-ascii?Q?JFF4kH2P9ELh0CHgDScM+E/ZYdePM3dkQGwc/8hlRlb+WF6SRXLs4IFiaAkf?=
 =?us-ascii?Q?swoCNTsNhR4lKce8TqGrVBDdYa0crB8C4NIa7zYcnNSycie63QYz1mv/COW3?=
 =?us-ascii?Q?yBPmhq9RO0O94i0elhdsbSh37Gaz/rwtTs4CuGtYjSlEhxuIRdTgwIFecAoE?=
 =?us-ascii?Q?Evj3ajjONI/OCslrlHKDurkXqQneQTaWZC5jsLdZWXusmsU7fXSOv77peeKK?=
 =?us-ascii?Q?cHxt0Ew4vl0pXq8O07DGA+eCoJoMruEFXo5AuSa95WqMMGXyZsF6+Svs8hG2?=
 =?us-ascii?Q?W4RDAwUWayCsPDM3KWQ7agNc186RHePt/IqLGwyU6+DYQCT5zgPWhPnd88Rm?=
 =?us-ascii?Q?yL87JLWbjdqHXyUlvDuTKVckVjVL9EeoTx0hQxDJ9xvrd5lcVDzcnpnc75Nt?=
 =?us-ascii?Q?astc2JpugvWedCe3UJ0zkD51YFzwlS1/HFcPrW0Qw1/3ViX1giSIlfLvkCvI?=
 =?us-ascii?Q?uL4rhqm6kHUv1V4hnXP6lg3Nm1okGfut8HjKkqTg2YM0cnHzXyx140kPYmUd?=
 =?us-ascii?Q?WVnoTKNiF4WT7Is1d8iVMXtMqYxw+/uN86gJmxzttvKtbHzA4cYbPgpv0z7G?=
 =?us-ascii?Q?+7Z/B8I6KWLSmTfmBANDjE53GPhv79JbfmCCQ7pBlx8Rl5hKoFlh1eUtjEml?=
 =?us-ascii?Q?LZNOju7K0UJAhVIKmwOu5uPKsOTbygO0SdL9poeUhSsK8YZxOkpsLg8xDtCL?=
 =?us-ascii?Q?jEg6FTAdPOXs96esOdaUCBFOVY9Ef1CwjPbtOl+1e5lGSpAKBpm0u3CY8UJs?=
 =?us-ascii?Q?4w0gI6HHW6JQIF7Idxaeb1Xwr2ZlVeNrX5kUzjeu+HebG9ngYAd3oY0M7J7h?=
 =?us-ascii?Q?zVPtdfZGRzOqjmHZ8bTfj5c58OoOEaaz8EmIS9U6GTDrkGsggGWmxeL6qMDZ?=
 =?us-ascii?Q?dy4V8fvGgoYFAqN9otHO8CcXJTjze3wkCljkQyEziFcsvPPfzZFMQtXLyvSq?=
 =?us-ascii?Q?PDfnc4XZteWujnilICDVyaAadi/IDLsTdmnG/hetSdU5q898/P02gFLQd3IP?=
 =?us-ascii?Q?kzr4bc7thVK8LddKXaWueTElk3H5m2It1OYiSSc/gxD2zDt7M1joDi/gzMi4?=
 =?us-ascii?Q?YfRoPEV29DeaHsWEAc5HolZXZrORkJDw2qPtcJrjHG+zpdc1TRuxEYerWbyG?=
 =?us-ascii?Q?zhvmnsMkPVF5vfQmUx9yBGQgcXSloRNls2D7DKJVJ/3tA6p/Ar/tKn4icY8T?=
 =?us-ascii?Q?M5qjNiz+54XFh4nD30nqWnl3y0e2C5c1wxISLiPMmYdRzowqUQOkUXvYGilN?=
 =?us-ascii?Q?/8UdfXGzHu5r5HdA5+ajhzkyeSbnBAB88Jj7LJuCrHmp6RtJK0gF7DnvtO+h?=
 =?us-ascii?Q?HadeyTgHtVkSGf5sWUzJfss5LQP7+GRd8VMtMxLtDZ2vyM94jxJbp+MGkGa6?=
 =?us-ascii?Q?FFavRIO8Wk/qwzUwXDHLCQL9/OhLNxh3tF0gOQz0i1dbFDGlMsO8obCTiTXA?=
 =?us-ascii?Q?5H7Fkt0ywrjhYzgmgXT0DHojXvfYBKU=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-Exchange-RoutingPolicyChecked: HS6lXWBLlPGgS3Xf6S6xfy6LwMju9f8fStcjaXUA9mT8cWS3WHgi4X4t/yUmCaqfj+jPe1mppbW+ct3DWOh7ihZlvusRxxoHClzx8Qeye+oY/LxGhISoLQABn59eyuvSsotHcHcz/eaSTtcLuvXJ811hMwGmye7jlvjqQugHQhqFtdVCSbOyW7BOKcbMS4ESGgc0tKxqs41+sWmlGRPoakGYZjA6fGXbT8vaSCUx0+xJImcS/dgq84JRxiC6tBYq+99BHpUn4VNYaGiZd/NiOSKFK3NSWsuwXgagepKhCunFCpDN2RLNnui8Jo2R8dYDU9RWe/rwu6KXvdckjekF4w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b4475d0-fa19-43fe-9e1a-08df5cff5ff1
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:06:40.5266
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /sBhByj0uMiPbJ3ov42TI4EIbETwLJPVssugfICuC4IO8vyP0mJ+5Fj5vffqsS9u4+sg1nhSzZ8bYK+CJ7Goc15d/6mvvaqzzNVOr3YZikE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6185
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
> Sent: Thursday, December 17, 2026 7:50 PM
> To: intel-wired-lan@lists.osuosl.org
> Cc: netdev@vger.kernel.org; bpf@vger.kernel.org; Nguyen, Anthony L
> <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Keller, Jacob E
> <jacob.e.keller@intel.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Michal Kubiak <michal.kubiak@intel.com>;
> Andrew Lunn <andrew+netdev@lunn.ch>; David S. Miller
> <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>; Jakub
> Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Alexei
> Starovoitov <ast@kernel.org>; Daniel Borkmann <daniel@iogearbox.net>;
> Jesper Dangaard Brouer <hawk@kernel.org>; John Fastabend
> <john.fastabend@gmail.com>; Stanislav Fomichev <sdf@fomichev.me>
> Subject: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
>=20
> Since the commit below, rx_buf_len is not set for a ring with an XSK
> pool, and the NIC uses the value left by the page pool: 3712 bytes
> instead of
> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
> for the shared info. Before commit 4c75f44bd87d ("xsk: Keep the shared
> info of zero-copy buffers in kernel memory"), xsk_buff_add_frag()
> overwrites packet data there.
>=20
> With smaller chunks or with UMEM headroom, the NIC can also write past
> the end of the chunk.
>=20
> Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
> bytes of UMEM headroom.
>=20
> Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
> Cc: stable@vger.kernel.org
> Reported-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
> AI assisted (Opus 5.5).
>=20
> Independent of my other AF_XDP fixes, can be applied in any order.
>=20
>  drivers/net/ethernet/intel/ice/ice_base.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c
> b/drivers/net/ethernet/intel/ice/ice_base.c
> index 3c44e112acf9..d4cf021e0fa2 100644
> --- a/drivers/net/ethernet/intel/ice/ice_base.c
> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
> @@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>  		if (ring->xsk_pool) {
>  			u32 frag_size =3D
>  				xsk_pool_get_rx_frag_step(ring->xsk_pool);
> +
> +			ring->rx_buf_len =3D
> +				xsk_pool_get_rx_frame_size(ring->xsk_pool);
>  			err =3D __xdp_rxq_info_reg(&ring->xdp_rxq, ring-
> >netdev,
>  						 ring->q_index,
>  						 ring->q_vector-
> >napi.napi_id,
>=20
> base-commit: 484e57d2728ce26614e362891e2567e84245eab3
> --
> 2.47.3

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
