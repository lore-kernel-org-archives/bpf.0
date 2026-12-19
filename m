Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797683707;
	b=LrFg+/E2Qpi8dnm8QVETAJ/WJfu8XdLzbVaShx1Uw523nJk2NqRc8Lj6+ILJcJ8Ip3zx
	 GiOFFRGbukVHJeB1JJ4F4hiZ1aQjWT2Ux7DfmOHJEWmzku26URsODZvoGg+AI1HcshFdd
	 PrwuUh+9eRIP105HO8nAI0Q1gOv5Z2rK1rGldbf1tTRZ4Xs688lLi+RV444c18hQSD/iA
	 djsdCz89+TKXwiSKq30FZ/hTpRHQcMddHQSeRsPzp3giomoyPDATpYkJCZxPXdBrcXC5C
	 kRMJFTDSnY3edrjkRXovvbAvBnYxJZw+3lWbBoFN6gjT5c05jEnfM2/GnG99Z/yPZvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683707;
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
	bh=sioZpeczgwK8cCBZ5sfvcEoajDkkqGi+WVy8VfCFY3k=;
	b=dkeUX0ZV6tshe2gHDJvWhWaiy4yR9e6Im+RR/Asj0/dZIUlQJBr8uu7/wOUgdLfG60+b
	 zAy2RaKYaZYFddvenx7WQY05v/L77UKg+LP45Hl874ze+tuoEJCHl5XlGpzE6yKOSUL/D
	 +XHL4Jme+95zdb+3I/5D7rPMjrEUM+1/j9Ox3XAouEneXMkmmEbEa8zwI3YasLxaUkMvb
	 pgB+VpNK23WA4Dbf2dIstViYRvUtC9AfqoWLjxtVEfQQ+QHWxPSfUE0A9FjgNssfaBGru
	 tXNd76PzhrfqvZMa5rPr+9H324b4ZBv7Cy/CQc6I07eY84DH9uVXc09AP8iFsPIRWcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Unt1+Msz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D95E606A32F;
	Sat, 19 Dec 2026 12:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D95E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Unt1+Msz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797683707; x=1829219707;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=sioZpeczgwK8cCBZ5sfvcEoajDkkqGi+WVy8VfCFY3k=;
  b=Unt1+MszQiG8oWH4wcwszi9NSnDeE4Pq9MNjvEjaduJeI8Zdd/XARzG1
   hd7iS3IMqnTSqAag+8YatPIKMtvKegPp7FRQEqhpAiOZJ6iAn0YVnO7Kd
   38nv5KhrYsDaeKdRKqmC68EUkoo6iEk5TnalLWRpYl2ij3tSkNMrSu5r6
   ZkvkY1hmL00+sxa/bL1Cq20eFDqnGupU4PTBsCeR5ovSvAKPBB/23HKUY
   INlHILnByzEw6p7mfGh2KezzwuE8Uod/DQacEBW/LEUjxHoHiETzJNdij
   0RqhoZ/QhxIz/qWoHD5/49GDuycGr6A/u50j3EM7bdM/j6GvyNmtbHhAo
   w==;
X-CSE-ConnectionGUID: t1pypz0eT72nhSNKajek4g==
X-CSE-MsgGUID: FCoJHkIWQHiSH77zUmuggw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6692678"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6692678"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 04:34:59 -0800
X-CSE-ConnectionGUID: d3jPKE8zRfeVJiFet4oyXg==
X-CSE-MsgGUID: 0DUAIy91SOuwPPsr0u/PzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18179391"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 04:34:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 04:34:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 19 Dec 2026 04:34:57 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.56) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 04:34:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GNOoO9KekWZyZ8b9+phw5Ou32Bds7VlG9QmmV7edpuzZKVqsehbRuQp58WHiNnplkIbaX0N3Orsgg3463cQGyN0Ynj+ygrCBvjhwhZKJrhZocZvqkWj8kqJ9n/aXG20UaOSo7papaGMnFYWNDpFk+ZjKvdRf0AZiJ47XnEEcYUV+Iw9gNDUs4Jyi7fKnPDtR7UOTAaL3e7Vm6k0z5l6zG5kzslHSX0LpLOc4YyOaM9lVjsKZNvc9LGC8sHw3DEGs6RFkShd4a9w2+ZpH5JNTfeOvq6xUZCBTSco2N2Qe+kRCfAaLtGlg6FL/TgDvrHtqQwxDyKHsiFAr01GoxcbSGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sioZpeczgwK8cCBZ5sfvcEoajDkkqGi+WVy8VfCFY3k=;
 b=yfeuCMSx0SIt8IGnEAki8spGTwTtYw/HLNd5lMI/k4ESLIY8D3gkyagIDhrk04sUdAM63mOEY4diXbSiJ55ORQrmARr85Xv2X8PNP0aLYRu1J4Ut9dPnZ2FPf80obx+K9v7SWQgL/ir20W4JSLDMH5adOuezlsUMA1x7QolrFyhPhdERzlAyGyp8Z4TWNPGHTcbZh8IatJJneK8WwjqemZry0sgDkGvtdVDNnUtbICilpF+Mk5cnG3YdY6LKzNwsCFNWpPXnoM/T1VbTkdQzxyK9LSZsL46l2r0T7gBowWkKyibrd1dYC48EPdja0RYaof2wGx2w46Q2HLbbTrHKLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5493.namprd11.prod.outlook.com (2603:10b6:208:31f::5)
 by SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 12:34:53 +0000
Received: from BL1PR11MB5493.namprd11.prod.outlook.com
 ([fe80::6fb7:3e29:db28:7eb]) by BL1PR11MB5493.namprd11.prod.outlook.com
 ([fe80::6fb7:3e29:db28:7eb%5]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 12:34:52 +0000
From: "Temerkhanov, Sergey" <sergey.temerkhanov@intel.com>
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
	<linux-arm-kernel@lists.infradead.org>, Lorenzo Bianconi
	<lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>, Jordan Rhee
	<jordanrhee@google.com>, Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: RE: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
Thread-Topic: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
Thread-Index: AQHdjy6qn3ArRpRr5UeUGKnaLt34GLdkRlLg
Date: Sat, 19 Dec 2026 12:34:52 +0000
Message-ID: <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-20-gsmecher@t0.technology>
In-Reply-To: <20261218202953.3275-20-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5493:EE_|SA1PR11MB8393:EE_
x-ms-office365-filtering-correlation-id: 58d7fde5-f9be-4b08-ebc0-08df5dcc7afc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|38070700021|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|56012099006|261026121527099003|11063799006|4143699003;
x-microsoft-antispam-message-info: L0XMaAbjp7GWeDj7amtx5X2ZnEZoULqjTJWCAmQteEPizwgq/EeqzLKPivEHdjt7239otxEPJgs60ok3JoJub092rTqZb5HjrSBTSszj83JaUVoXu1W67KICTdGRD7mE0cQ1vhHBP25Pwq3JLgYRDfz14u6nuMW7TVvTvN+10t66WuKZ6H+Ig/5WDgCx0UiJ0Rxuq8hzwFXBf39drOXbQXWFJdQQKDMhgFbY4nTFIN/7Gi9FFC8AdLtPRag5JzgqbBBquD70f6vZI7aehUzRspMzTp+R8h5SQBr9SkDjH8Ps4lOFaClV2xscJKIRA69N5p6zKn7jdxFdYXHpm6v6HYBhWbQvvmHrHeDtFyL8EsOKc21JJwt6YZr9pfycsbCg56pSFpyuyLi8E1bO9x24WYMn/7XizYqPcaFQ9ynk73HIf+Io2gSaIsPYDv1bZlqwIWxaNLqPFgMz75NztHuFz0u/Fr96Hr1sWmT8xagWtshWtVZGqXtr1u9XdU2vCD2BzIuzw7BsaBOPvJZqk/pn2mf6kUG1gZNsmAe89p6Q69Dx3v3Dkt6COGEh2geMkfn7Z8vzrrl95enz1ha/e+Z9FIwCpWxY5Kmc/MHaru25UWtsCa1DEBmxVJBrVwK9s3a6vjVbs6+954fCfkwIYmXFCCIqI1kPiTuOd5ikBEBLepNkDb+fb39kBPBKc8Z28THZAL9qPb74+Ohe+dFYs+BzLOpiBBIGYRTBLrqdiddK8ow=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5493.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(38070700021)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(56012099006)(261026121527099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?f3UP0IIi2IYj9okvsdS4rBewEf7k2hoZgLs74LPGYAPl3NWf5rh34kvULj?=
 =?iso-8859-1?Q?IXKLyjIbUCQ9y67C1kc0dsdY7FEKDChtmYcTF0C8axpd7tP2OHEtsuNOVS?=
 =?iso-8859-1?Q?MpY0Nd5s8qd7CrGcyef/iNPWYUkwLV7X2GKyy3/vF+69ZaDODBZhWeMbBn?=
 =?iso-8859-1?Q?mItzhd2zBb9sJhfYPka7RUrT2BaLWiYn6I+gL6A6BkkExdGO41vr9cqdoe?=
 =?iso-8859-1?Q?A1puYMfhhLQwXd/0I7qh0wj3npjGRXB5cVcQk4yiee3QW4FjElbW6JCoFR?=
 =?iso-8859-1?Q?w+uAHl6/lshhGc1TLEIRnEdsOptHqok+F8xpEFeBljt0ZdphIv5Map1u+j?=
 =?iso-8859-1?Q?Ykvvr3T22hGCx8C0tLNybjTidalu9ZiSL4K05/DcWNPgNPHRNHh1Z6u7B5?=
 =?iso-8859-1?Q?QsD1lWbLKyBkZJfgWBQctKiIY0SLgc3gHQvyMAblYaHV3SwSJ3K5fFbTGx?=
 =?iso-8859-1?Q?XkzhRkvu6mt0gQvtJJ9jAZmAzdeigIS0RafTDIGrgyn4MVpuQk8N6BNf0q?=
 =?iso-8859-1?Q?ywhScwOvzMbdsVVUG5dRCxyHh7hgGxtkVemsvOZ7uXIUVAELhe82TLeiNC?=
 =?iso-8859-1?Q?QjNJBokOpzGpZRkYwQVhhgP6HywwMPeNoO+sW3ea3a+A+FGccIYZv4bV8n?=
 =?iso-8859-1?Q?q2/9Ii5Kr3kKIjWKzhOclOVzdk97WvTVKIz8p6X/H/YFVSW+wn7p0AGiMF?=
 =?iso-8859-1?Q?de48pygv4JSp9DN0L7ndLH+9tIXULAUgnP2pQAZwnJwww6s66vSIXGl7gx?=
 =?iso-8859-1?Q?VPh7V90fWY3IMRq0IU7JyGVPCKVRuMAVPRXNUBDwT/D6/SqHsXQpwAON/r?=
 =?iso-8859-1?Q?nc6fgX1gNIx8YSvbCf7jEfcbzKBBsPLILJi/8g0vLnsenocVO33gzhkvze?=
 =?iso-8859-1?Q?extT0ZVAncGnCA+YsJDRDWvySqaHkpGJS50CGz1uK/DdnwSk1hYnXIpnDu?=
 =?iso-8859-1?Q?aBQaX/3/jKYSTMKogLf45ceKGEaNgVi3NCDh5lWxzTO1pf7fdC/utTJA6j?=
 =?iso-8859-1?Q?oXhUUFlaO37Xk+bJRRgMOpwBzU4s8/HkG3IljqQb6nYHPzQ2xC+TgHFize?=
 =?iso-8859-1?Q?fOnXNM+LOCmpW3OY+iJIaoCvTSa0JBfKibtnulNfAlXPlpRN1dJlv/e3m4?=
 =?iso-8859-1?Q?RvGNdN1Gf1K8vmHbS01O8dodFTEKIATzj+AqLFRfDFEsoGJGap5jTZQJKn?=
 =?iso-8859-1?Q?NK4I+Mqbsu71tWc2UkJmAXm7z5NJN90HGJf57Vr2f0W68OINFoPNq/ROiD?=
 =?iso-8859-1?Q?DAXyGfyKpTvZVeFylty7+LCnzJ49KwjcKnEQaQxdY05yjKaqJrcueRsdEr?=
 =?iso-8859-1?Q?BqFOPliIFFv5VheuML992ind4HuWi8bQmJr0wfuyfVJUCEE2l0aSW4Ce9A?=
 =?iso-8859-1?Q?x05joXvMPrdresKFRhcBP3kiVrDy156mTxmBQ/pbfDgNPNqm0RscsiPE0/?=
 =?iso-8859-1?Q?r4fO+3iTUVzud+al8iaw6XU65h8Ruu8jC3ilPc1NhCD4rmnivptnNED25w?=
 =?iso-8859-1?Q?6pCDTS2DQS68PP4Td9k4h8G2GNVEzN8MPL38d6gImFhzCxbAJf2A3JlecT?=
 =?iso-8859-1?Q?Y+Xfr/9z777VP51tqgZr5iUXyc9BBC5+nocWdRHORH5D/A0jBFB/Dw6EqO?=
 =?iso-8859-1?Q?DG81RPWIVkhd5No/diQ6RJJWGkhOZNUB2PyYXCliMbHcq0PPxDjm/Iq9pi?=
 =?iso-8859-1?Q?4/yzaZ+kAVpFSrT16dnB+obXQS9NUtRbiSbPIeU2UaPYS9RQe4HXZQCOUk?=
 =?iso-8859-1?Q?sIeNK3WH7wWFgr7Otcnlb/1Lh0dfaM5LyB7/KHNSor2p43G7JWV743aEPS?=
 =?iso-8859-1?Q?s0IONieiIA=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: Rkcj5GFoWF+TKD4RMmnpXUUS8Cxk91rBw26etZ/Pgeuxb6mj8fpGSSiMZn3YVlciD+rYYUoAJyoD6YkrTnAACryWHnVBO1QwCrU5fvFWK5xDxSea3KYcxkgRVNv033tLZJhhw74NVt9J8VfpQlgboNcr7kI/CEmcXkcooqViQ/4/lfLzls+oyIgChzlgzi2O9bhpGRufbDPEj3UExx2leXYEl4ZBeq7tL4Fogss7VeUqO0Vz4VsbGGkxSf7A3IW6q1ZsqMcCd+jwVO37ADRCVZt+ajaO9GKW46Vl46cy+GatXXSQnQaN4gaXtI0U2JlnARCeuFhkHIGkYqPjgpcdmg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5493.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58d7fde5-f9be-4b08-ebc0-08df5dcc7afc
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 12:34:52.7936
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XLfrDyzBrEWs3isc364Vz9H5r7gjpw50wUKfZMLlKfkkaWZ4nAvPByaPrqcSEZoTWaj1R1H84wcdKCCoHE9yy7iRPCsvkFfYHMtBMGAw/BE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
...
> Subject: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames=
 on
> AF_XDP Tx rings
>=20
> An XDP frame with frags uses one descriptor per buffer, and only the last=
 one
> has the RS bit. The cleanup for rings with an AF_XDP socket frees the fra=
me
> when the first one is done, and treats the others as AF_XDP
> descriptors: it reports bogus completions to userspace, and never unmaps =
the
> frags.
...
> +static u16 ixgbe_clean_xdp_tx_frame(struct ixgbe_ring *tx_ring, u16
> +ntc)
>  {
> -	xdp_return_frame(tx_bi->xdpf);
> -	dma_unmap_single(tx_ring->dev,
> -			 dma_unmap_addr(tx_bi, dma),
> -			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
> -	dma_unmap_len_set(tx_bi, len, 0);
> +	struct ixgbe_tx_buffer *tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +	union ixgbe_adv_tx_desc *eop_desc =3D tx_bi->next_to_watch;
> +	struct xdp_frame *xdpf =3D tx_bi->xdpf;
> +	union ixgbe_adv_tx_desc *tx_desc;
> +
> +	tx_bi->xdpf =3D NULL;
> +	tx_bi->next_to_watch =3D NULL;

It might be worth checking whether these NULL stores can become visible lat=
er than the values for the same slot
that ixgbe_xmit_xdp_ring() has republished. On some platforms the next_to_c=
lean store (a plain store at the end
of ixgbe_clean_xdp_tx_irq()/plain load in ixgbe_desc_unused()) may apparent=
ly become visible to another CPU
before those NULL stores are.

A frame >=3D 2 descriptors long is reusable as soon as next_to_clean advanc=
es past it, and ixgbe_desc_unused() then
reports m-1 free descriptors, enough for a new frame. ixgbe_xmit_xdp_ring()=
 may refill the head slot immediately
after the next_to_clean store then.

> +
> +	do {
> +		tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +		tx_desc =3D IXGBE_TX_DESC(tx_ring, ntc);
> +
> +		dma_unmap_single(tx_ring->dev,
> +				 dma_unmap_addr(tx_bi, dma),
> +				 dma_unmap_len(tx_bi, len),
> DMA_TO_DEVICE);
> +		dma_unmap_len_set(tx_bi, len, 0);
> +
> +		if (++ntc =3D=3D tx_ring->count)
> +			ntc =3D 0;
> +	} while (tx_desc !=3D eop_desc);
> +
> +	xdp_return_frame(xdpf);
> +
> +	return ntc;
>  }
>=20

